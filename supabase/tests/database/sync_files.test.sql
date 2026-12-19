-- S5-4c (ADR-0160; migration 20261218000001_sync_files.sql): allow/deny for
-- the sealed files of sketches in Storage, per caller.
--   A owns a personal workspace; B is another account; anon has no session.
--   A writes and reads its files; B reads, writes and deletes nothing of A's;
--   a file is written once; only names '<workspace>/<64 hex>' are taken;
--   missing_sync_files answers only to who may write the workspace.
begin;
create extension if not exists pgtap with schema extensions;
select no_plan();
-- Storage refuses SQL deletes unless asked; asked here, so the policies decide.
set local storage.allow_delete_query = 'true';
insert into auth.users (id, email) values
  ('00000000-0000-4000-8000-0000000000f1', 'fa@example.test'),
  ('00000000-0000-4000-8000-0000000000f2', 'fb@example.test');
create function pg_temp.as_account(who uuid) returns void language sql as $$
  select set_config('role', 'authenticated', true),
         set_config('request.jwt.claims', json_build_object('sub', who, 'role', 'authenticated')::text, true);
$$;
create function pg_temp.as_anon() returns void language sql as $$
  select set_config('role', 'anon', true), set_config('request.jwt.claims', json_build_object('role', 'anon')::text, true);
$$;

select is((select public from storage.buckets where id = 'sync-files'), false, 'the bucket is private');
select is((select file_size_limit from storage.buckets where id = 'sync-files'), 52428800::bigint, 'at most 50 MB an object');

select pg_temp.as_account('00000000-0000-4000-8000-0000000000f1');
insert into public.account_workspaces (workspace_id, wrapped_key, unlock_kind)
  values ('10000000-0000-4000-8000-0000000000f1', '\x01', 'recoveryKey');
select lives_ok($$ insert into storage.objects (bucket_id, name)
                   values ('sync-files', '10000000-0000-4000-8000-0000000000f1/' || repeat('a', 64)) $$,
                'A writes a file of its workspace');
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'), 1, 'A reads it');
-- A file is written once: there is no update policy, so an update changes nothing.
update storage.objects set name = '10000000-0000-4000-8000-0000000000f1/' || repeat('c', 64) where bucket_id = 'sync-files';
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'
            and name = '10000000-0000-4000-8000-0000000000f1/' || repeat('a', 64)), 1, 'it is still as written');
select throws_ok($$ insert into storage.objects (bucket_id, name)
                    values ('sync-files', '10000000-0000-4000-8000-0000000000f1/not-a-file-id') $$,
                 '42501', null, 'a name that is not a file id is refused');
select throws_ok($$ insert into storage.objects (bucket_id, name)
                    values ('sync-files', '10000000-0000-4000-8000-0000000000f9/' || repeat('b', 64)) $$,
                 '42501', null, 'a file of a workspace that is not A''s is refused');
select is(public.missing_sync_files('10000000-0000-4000-8000-0000000000f1', array[repeat('a', 64), repeat('b', 64)]),
          array[repeat('b', 64)], 'of two files, the one not there');
select is(public.missing_sync_files('10000000-0000-4000-8000-0000000000f1', '{}'), '{}'::text[], 'none asked, none missing');
select throws_ok($$ select public.missing_sync_files('10000000-0000-4000-8000-0000000000f1',
                      array(select lpad(to_hex(i), 64, '0') from generate_series(1, 1001) i)) $$,
                 '22023', null, 'at most 1000 at a time');

select pg_temp.as_account('00000000-0000-4000-8000-0000000000f2');
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'), 0, 'B reads none of A''s files');
select throws_ok($$ insert into storage.objects (bucket_id, name)
                    values ('sync-files', '10000000-0000-4000-8000-0000000000f1/' || repeat('d', 64)) $$,
                 '42501', null, 'B writes nothing into A''s workspace');
delete from storage.objects where bucket_id = 'sync-files';
select throws_ok($$ select public.missing_sync_files('10000000-0000-4000-8000-0000000000f1', array[repeat('a', 64)]) $$,
                 '42501', null, 'B cannot ask which of A''s files are there');

select pg_temp.as_anon();
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'), 0, 'anon reads nothing');
select throws_ok($$ select public.missing_sync_files('10000000-0000-4000-8000-0000000000f1', array[repeat('a', 64)]) $$,
                 '42501', null, 'anon cannot ask');

select pg_temp.as_account('00000000-0000-4000-8000-0000000000f1');
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'), 1, 'B''s delete removed nothing of A''s');
delete from storage.objects where bucket_id = 'sync-files';
select is((select count(*)::int from storage.objects where bucket_id = 'sync-files'), 0, 'A deletes its own files');

select * from finish();
rollback;
