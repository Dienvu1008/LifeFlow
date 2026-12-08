/// LifeFlow domain (P01). Pure domain models, rules and events per bounded
/// context. Depends only on foundation + time_kernel (no Flutter, no database,
/// FF-ARCH-01). Task Management lands in P01; other contexts in their phases.
library domain;
export 'src/ai.dart';
export 'src/ai_day_plan.dart';
export 'src/checklist.dart';
export 'src/data_classification.dart';
export 'src/documents.dart';
export 'src/focus.dart';
export 'src/goals.dart';
export 'src/item_color.dart';
export 'src/item_files.dart';
export 'src/lexicon.dart';
export 'src/lookup_egress.dart';
export 'src/measurement.dart';
export 'src/order_key.dart';
export 'src/reading.dart';
export 'src/review.dart';
export 'src/sync_merge.dart';
export 'src/task.dart';
export 'src/vocabulary.dart';
export 'src/workspace.dart';
