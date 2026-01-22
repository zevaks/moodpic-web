import '../database.dart';

class MoodboardsTable extends SupabaseTable<MoodboardsRow> {
  @override
  String get tableName => 'moodboards';

  @override
  MoodboardsRow createRow(Map<String, dynamic> data) => MoodboardsRow(data);
}

class MoodboardsRow extends SupabaseDataRow {
  MoodboardsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MoodboardsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String get mdbTitle => getField<String>('mdb_title')!;
  set mdbTitle(String value) => setField<String>('mdb_title', value);

  String? get mdbType => getField<String>('mdb_type');
  set mdbType(String? value) => setField<String>('mdb_type', value);

  String? get mdbCoverUrl => getField<String>('mdb_cover_url');
  set mdbCoverUrl(String? value) => setField<String>('mdb_cover_url', value);

  String? get mdbPrice => getField<String>('mdb_price');
  set mdbPrice(String? value) => setField<String>('mdb_price', value);

  String? get mdbDescription => getField<String>('mdb_description');
  set mdbDescription(String? value) =>
      setField<String>('mdb_description', value);

  String? get mdbPolicy => getField<String>('mdb_policy');
  set mdbPolicy(String? value) => setField<String>('mdb_policy', value);

  String? get mdbTerms => getField<String>('mdb_terms');
  set mdbTerms(String? value) => setField<String>('mdb_terms', value);

  String? get mdbBkgColor => getField<String>('mdb_bkg_color');
  set mdbBkgColor(String? value) => setField<String>('mdb_bkg_color', value);

  String? get mdbBkgColorTitle => getField<String>('mdb_bkg_color_title');
  set mdbBkgColorTitle(String? value) =>
      setField<String>('mdb_bkg_color_title', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get mdbDateShoot => getField<String>('mdb_date_shoot');
  set mdbDateShoot(String? value) => setField<String>('mdb_date_shoot', value);

  String? get mdbLanguage => getField<String>('mdb_language');
  set mdbLanguage(String? value) => setField<String>('mdb_language', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  DateTime? get mdbShootDate => getField<DateTime>('mdb_shoot_date');
  set mdbShootDate(DateTime? value) =>
      setField<DateTime>('mdb_shoot_date', value);

  bool? get isPublic => getField<bool>('is_public');
  set isPublic(bool? value) => setField<bool>('is_public', value);
}
