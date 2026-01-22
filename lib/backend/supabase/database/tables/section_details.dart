import '../database.dart';

class SectionDetailsTable extends SupabaseTable<SectionDetailsRow> {
  @override
  String get tableName => 'section_details';

  @override
  SectionDetailsRow createRow(Map<String, dynamic> data) =>
      SectionDetailsRow(data);
}

class SectionDetailsRow extends SupabaseDataRow {
  SectionDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SectionDetailsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get sectionId => getField<String>('section_id')!;
  set sectionId(String value) => setField<String>('section_id', value);

  List<String> get images => getListField<String>('images');
  set images(List<String>? value) => setListField<String>('images', value);

  String? get text => getField<String>('text');
  set text(String? value) => setField<String>('text', value);

  List<String> get comments => getListField<String>('comments');
  set comments(List<String>? value) => setListField<String>('comments', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  dynamic get checklist => getField<dynamic>('checklist');
  set checklist(dynamic value) => setField<dynamic>('checklist', value);

  dynamic get links => getField<dynamic>('links');
  set links(dynamic value) => setField<dynamic>('links', value);
}
