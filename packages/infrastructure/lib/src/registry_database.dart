// P01 T6c (SR-03, ADR-0023): the device-level profile registry. Each
// LocalProfile has its own database file and key; this small database only
// lists the profiles on the device (for the chooser and account lookup) and
// remembers which one is active. It holds no user content; since AUTH3
// (ADR-0113) also each account's name, email and picture from its provider
// (personal data, so it stays here, encrypted, never exported). Encrypted with its
// own key under the same at-rest policy as the profile stores.
import 'package:drift/drift.dart';

part 'registry_database.g.dart';

@DataClassName('RegistryProfile')
class RegistryProfiles extends Table {
  TextColumn get id => text()(); // profileId (UUID v7), same id as in its store
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get accountId => text().nullable()(); // non-secret (OQ-WA-1)
  TextColumn get accountProvider => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  // Mirrors the profile store (ADR-0024): locked until its account signs in.
  BoolColumn get signedOut => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  // AUTH3 (ADR-0113): how the account presents itself, from the provider at
  // its last sign-in. Device-level presentation, not profile data: never
  // exported or synced; gone with the profile.
  TextColumn get accountName => text().nullable()();
  TextColumn get accountEmail => text().nullable()();
  BlobColumn get accountAvatar => blob().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Small key/value facts about the device layout (e.g. that the pre-SR-03
/// shared database was migrated).
class RegistryMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [RegistryProfiles, RegistryMeta])
class RegistryDatabase extends _$RegistryDatabase {
  RegistryDatabase(super.e);

  /// v1 (T6c) initial; v2 (T6c, ADR-0024) registry_profiles.signed_out;
  /// v3 (AUTH3, ADR-0113) the account's name, email and avatar.
  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(registryProfiles, registryProfiles.signedOut);
          }
          if (from < 3) {
            await m.addColumn(registryProfiles, registryProfiles.accountName);
            await m.addColumn(registryProfiles, registryProfiles.accountEmail);
            await m.addColumn(registryProfiles, registryProfiles.accountAvatar);
          }
        },
      );
}
