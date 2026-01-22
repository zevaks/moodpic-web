import '../database.dart';

class SectionsViewTable extends SupabaseTable<SectionsViewRow> {
  @override
  String get tableName => 'sections_view';

  @override
  SectionsViewRow createRow(Map<String, dynamic> data) => SectionsViewRow(data);
}

class SectionsViewRow extends SupabaseDataRow {
  SectionsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SectionsViewTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get mdbId => getField<String>('mdb_id');
  set mdbId(String? value) => setField<String>('mdb_id', value);

  String? get sectionId => getField<String>('section_id');
  set sectionId(String? value) => setField<String>('section_id', value);

  String? get sectionTitle => getField<String>('section_title');
  set sectionTitle(String? value) => setField<String>('section_title', value);

  String? get detailId => getField<String>('detail_id');
  set detailId(String? value) => setField<String>('detail_id', value);

  List<String> get images => getListField<String>('images');
  set images(List<String>? value) => setListField<String>('images', value);

  String? get text => getField<String>('text');
  set text(String? value) => setField<String>('text', value);

  dynamic get checklist => getField<dynamic>('checklist');
  set checklist(dynamic value) => setField<dynamic>('checklist', value);

  dynamic get links => getField<dynamic>('links');
  set links(dynamic value) => setField<dynamic>('links', value);

  List<String> get comments => getListField<String>('comments');
  set comments(List<String>? value) => setListField<String>('comments', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get detailCreatedAt => getField<DateTime>('detail_created_at');
  set detailCreatedAt(DateTime? value) =>
      setField<DateTime>('detail_created_at', value);

  int? get sectionIdxOrder => getField<int>('section_idx_order');
  set sectionIdxOrder(int? value) => setField<int>('section_idx_order', value);
}
