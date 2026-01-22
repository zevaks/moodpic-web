import '../database.dart';

class GalleryViewTable extends SupabaseTable<GalleryViewRow> {
  @override
  String get tableName => 'gallery_view';

  @override
  GalleryViewRow createRow(Map<String, dynamic> data) => GalleryViewRow(data);
}

class GalleryViewRow extends SupabaseDataRow {
  GalleryViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GalleryViewTable();

  String? get folderId => getField<String>('folder_id');
  set folderId(String? value) => setField<String>('folder_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  List<String> get tags => getListField<String>('tags');
  set tags(List<String>? value) => setListField<String>('tags', value);

  String? get folderName => getField<String>('folder_name');
  set folderName(String? value) => setField<String>('folder_name', value);

  List<String> get images => getListField<String>('images');
  set images(List<String>? value) => setListField<String>('images', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
