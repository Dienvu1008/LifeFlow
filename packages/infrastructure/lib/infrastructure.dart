/// LifeFlow infrastructure (P01). The local Drift store with the
/// governance-ready schema (ADR-0009 shared columns; ADR-0011/0014 audit,
/// outbox, event log, dedupe) and an FTS5 index over task titles.
/// The domain layer never imports this; it reaches persistence via ports
/// (added in T2/T3). See docs/architecture/repository-structure.md, docs/data/.
library infrastructure;

export 'src/ai_assistant_service.dart';
export 'src/ai_context_builder.dart';
export 'src/ai_history_handlers.dart';
export 'src/ai_setup_service.dart';
export 'src/ai_history_service.dart';
export 'src/cloud_engine.dart';
export 'src/local_engine.dart';
export 'src/local_models.dart';
export 'src/app_database.dart';
export 'src/schema.dart';
export 'src/command_gateway.dart';
export 'src/task_command_handler.dart';
export 'src/profile_store.dart';
export 'src/profile_command_handler.dart';
export 'src/storage_security.dart';
export 'src/local_store.dart';
export 'src/account_service.dart';
export 'src/registry_database.dart';
export 'src/profile_directory.dart';
export 'src/profile_export.dart';
export 'src/profile_restore.dart';
export 'src/record_kinds.dart';
export 'src/pdf_text_index.dart';
export 'src/search_index.dart';
export 'src/search_service.dart';
export 'src/attachment_store.dart';
export 'src/export_archive.dart';
export 'src/document_command_handler.dart';
export 'src/document_folder_handler.dart' show DocumentFolderCommandHandler;
export 'src/document_service.dart';
export 'src/sketch_command_handler.dart';
export 'src/sketch_files.dart';
export 'src/sketch_rows.dart';
export 'src/sketch_service.dart';
export 'src/schedule_mapping.dart';
export 'src/schedule_inputs.dart';
export 'src/agenda_service.dart';
export 'src/calendar_service.dart';
export 'src/event_command_handlers.dart';
export 'src/data_transfer_service.dart';
export 'src/app_service_impl.dart';
export 'src/reminder_rows.dart';
export 'src/reminder_service.dart';
export 'src/execution_rows.dart';
export 'src/focus_command_handler.dart';
export 'src/focus_service.dart';
export 'src/habit_tracking.dart';
export 'src/task_target_ops.dart';
export 'src/measurement_command_handler.dart';
export 'src/habit_service.dart';
export 'src/goal_command_handler.dart';
export 'src/goal_service.dart';
export 'src/list_command_handler.dart';
export 'src/order_backfill.dart';
export 'src/organize_ops.dart';
export 'src/organize_rows.dart';
export 'src/overview_service.dart';
export 'src/shelf_command_handler.dart';
export 'src/extra_time_service.dart';
export 'src/checklist_service.dart';
export 'src/item_file_rows.dart' show maxStoredFilesLength;
export 'src/checklist_rows.dart'
    show
        maxStoredChecklistLength,
        maxStoredTickedLength,
        maxStoredTimeNotesLength,
        maxStoredTimePlaceLength,
        maxStoredTimeSubtasksLength,
        seriesVariationIdOf,
        timeChecklistIdOf;
export 'src/place_rows.dart' show maxStoredLinksLength, maxStoredPlaceLength;
export 'src/shelf_service.dart';
export 'src/workspace_settings_handler.dart';
export 'src/space_service.dart';
export 'src/sharing_service.dart';
export 'src/space_move_handler.dart';
export 'src/member_card_handler.dart';
export 'src/sync/space_leaving.dart';
export 'src/sync/data_licenses.dart';
export 'src/sync/file_sync.dart';
export 'src/sync/http_remote.dart';
export 'src/sync/memory_remote.dart';
export 'src/sync/passphrase_policy.dart';
export 'src/sync/recovery_key.dart';
export 'src/sync/sealing.dart';
export 'src/sync/space_key_service.dart';
export 'src/sync/space_keys.dart';
export 'src/sync/space_sync_service.dart';
export 'src/sync/sync_apply_handler.dart';
export 'src/sync/sync_engine.dart';
export 'src/sync/sync_review_handler.dart';
export 'src/sync/sync_scheduler.dart';
export 'src/sync/sync_service.dart';
export 'src/sync/sync_setup_handler.dart';
export 'src/sync/workspace_keyring.dart';
