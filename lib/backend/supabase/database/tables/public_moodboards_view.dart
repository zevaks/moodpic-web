import '../database.dart';

class PublicMoodboardsViewTable extends SupabaseTable<PublicMoodboardsViewRow> {
  @override
  String get tableName => 'public_moodboards_view';

  @override
  PublicMoodboardsViewRow createRow(Map<String, dynamic> data) =>
      PublicMoodboardsViewRow(data);
}

class PublicMoodboardsViewRow extends SupabaseDataRow {
  PublicMoodboardsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PublicMoodboardsViewTable();

  String? get moodboardId => getField<String>('moodboard_id');
  set moodboardId(String? value) => setField<String>('moodboard_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get mdbTitle => getField<String>('mdb_title');
  set mdbTitle(String? value) => setField<String>('mdb_title', value);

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

  String? get mdbDateShoot => getField<String>('mdb_date_shoot');
  set mdbDateShoot(String? value) => setField<String>('mdb_date_shoot', value);

  DateTime? get mdbShootDate => getField<DateTime>('mdb_shoot_date');
  set mdbShootDate(DateTime? value) =>
      setField<DateTime>('mdb_shoot_date', value);

  String? get mdbLanguage => getField<String>('mdb_language');
  set mdbLanguage(String? value) => setField<String>('mdb_language', value);

  DateTime? get moodboardCreatedAt =>
      getField<DateTime>('moodboard_created_at');
  set moodboardCreatedAt(DateTime? value) =>
      setField<DateTime>('moodboard_created_at', value);

  DateTime? get moodboardUpdatedAt =>
      getField<DateTime>('moodboard_updated_at');
  set moodboardUpdatedAt(DateTime? value) =>
      setField<DateTime>('moodboard_updated_at', value);

  dynamic get sections => getField<dynamic>('sections');
  set sections(dynamic value) => setField<dynamic>('sections', value);
}
