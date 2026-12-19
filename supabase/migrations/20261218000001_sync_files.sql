-- S5-4c (ADR-0160; the owner's exception to C3, ADR-0159): the sealed files
-- of sketches (their drawings and images) in Supabase Storage. A file is
-- sealed on the device with the workspace key and named by a keyed hash of
-- its content: the server sees sizes and times, never content, nor which
-- picture a file is.
--   bucket   sync-files, private, 50 MB an object (the free plan's most; the
--            app's files are at most 25 MB)
--   object   '<workspace id>/<64 hex file id>'; nothing else is accepted
--   read     whoever may read the workspace (private.role_in: its owner, an
--            active member of a space)
--   write    its owner or an editor; written once (no update policy)
--   delete   its owner only ("Delete my data from the server", which removes
--            the files before the workspace)
--   missing  public.missing_sync_files: of the ids given, those not there

insert into storage.buckets (id, name, public, file_size_limit)
values ('sync-files', 'sync-files', false, 52428800)
on conflict (id) do nothing;

-- The workspace an object belongs to, or null for a name that is not ours.
create function private.sync_file_workspace(p_name text) returns uuid
language sql immutable set search_path = '' as $$
  select case
    when p_name ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/[0-9a-f]{64}$'
      then split_part(p_name, '/', 1)::uuid
  end;
$$;
revoke all on function private.sync_file_workspace(text) from public, anon;
grant execute on function private.sync_file_workspace(text) to authenticated;

create policy sync_files_read on storage.objects for select to authenticated
  using (bucket_id = 'sync-files'
         and private.role_in(private.sync_file_workspace(name)) is not null);

create policy sync_files_write on storage.objects for insert to authenticated
  with check (bucket_id = 'sync-files'
              and coalesce(private.role_in(private.sync_file_workspace(name)), '') in ('owner', 'editor'));

create policy sync_files_delete on storage.objects for delete to authenticated
  using (bucket_id = 'sync-files'
         and private.role_in(private.sync_file_workspace(name)) = 'owner');

-- Of [p_ids] (file ids), those the workspace has not; at most 1000 asked.
create function public.missing_sync_files(p_workspace uuid, p_ids text[]) returns text[]
language plpgsql stable security definer set search_path = '' as $$
begin
  if coalesce(private.role_in(p_workspace), '') not in ('owner', 'editor') then
    raise exception 'not a workspace you may write to' using errcode = '42501';
  end if;
  if coalesce(array_length(p_ids, 1), 0) > 1000 then
    raise exception 'at most 1000 files at a time' using errcode = '22023';
  end if;
  return coalesce(array(
    select i from unnest(p_ids) as i
     where not exists (select 1 from storage.objects o
                        where o.bucket_id = 'sync-files' and o.name = p_workspace::text || '/' || i)), '{}');
end;
$$;
revoke all on function public.missing_sync_files(uuid, text[]) from public, anon;
grant execute on function public.missing_sync_files(uuid, text[]) to authenticated;
