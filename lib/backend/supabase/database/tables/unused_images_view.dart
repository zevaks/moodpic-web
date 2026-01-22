import '../database.dart';

class UnusedImagesViewTable extends SupabaseTable<UnusedImagesViewRow> {
  @override
  String get tableName => 'unused_images_view';

  @override
  UnusedImagesViewRow createRow(Map<String, dynamic> data) =>
      UnusedImagesViewRow(data);
}

class UnusedImagesViewRow extends SupabaseDataRow {
  UnusedImagesViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UnusedImagesViewTable();

  String? get bucketId => getField<String>('bucket_id');
  set bucketId(String? value) => setField<String>('bucket_id', value);

  String? get fileName => getField<String>('file_name');
  set fileName(String? value) => setField<String>('file_name', value);

  String? get fileId => getField<String>('file_id');
  set fileId(String? value) => setField<String>('file_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
