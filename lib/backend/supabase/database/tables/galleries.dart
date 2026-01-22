import '../database.dart';

class GalleriesTable extends SupabaseTable<GalleriesRow> {
  @override
  String get tableName => 'galleries';

  @override
  GalleriesRow createRow(Map<String, dynamic> data) => GalleriesRow(data);
}

class GalleriesRow extends SupabaseDataRow {
  GalleriesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GalleriesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String get folderName => getField<String>('folder_name')!;
  set folderName(String value) => setField<String>('folder_name', value);

  List<String> get tags => getListField<String>('tags');
  set tags(List<String>? value) => setListField<String>('tags', value);

  dynamic get images => getField<dynamic>('images');
  set images(dynamic value) => setField<dynamic>('images', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
