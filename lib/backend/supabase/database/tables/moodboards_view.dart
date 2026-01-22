import '../database.dart';

class MoodboardsViewTable extends SupabaseTable<MoodboardsViewRow> {
  @override
  String get tableName => 'moodboards_view';

  @override
  MoodboardsViewRow createRow(Map<String, dynamic> data) =>
      MoodboardsViewRow(data);
}

class MoodboardsViewRow extends SupabaseDataRow {
  MoodboardsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MoodboardsViewTable();

  String? get mdbId => getField<String>('mdb_id');
  set mdbId(String? value) => setField<String>('mdb_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get mdbTitle => getField<String>('mdb_title');
  set mdbTitle(String? value) => setField<String>('mdb_title', value);

  String? get mdbCoverUrl => getField<String>('mdb_cover_url');
  set mdbCoverUrl(String? value) => setField<String>('mdb_cover_url', value);

  String? get mdbType => getField<String>('mdb_type');
  set mdbType(String? value) => setField<String>('mdb_type', value);

  String? get mdbDateShoot => getField<String>('mdb_date_shoot');
  set mdbDateShoot(String? value) => setField<String>('mdb_date_shoot', value);

  DateTime? get mdbShootDate => getField<DateTime>('mdb_shoot_date');
  set mdbShootDate(DateTime? value) =>
      setField<DateTime>('mdb_shoot_date', value);

  DateTime? get mdbCreatedAt => getField<DateTime>('mdb_created_at');
  set mdbCreatedAt(DateTime? value) =>
      setField<DateTime>('mdb_created_at', value);

  DateTime? get mdbUpdatedAt => getField<DateTime>('mdb_updated_at');
  set mdbUpdatedAt(DateTime? value) =>
      setField<DateTime>('mdb_updated_at', value);
}
