import '../database.dart';

class PhotoshootsViewTable extends SupabaseTable<PhotoshootsViewRow> {
  @override
  String get tableName => 'photoshoots_view';

  @override
  PhotoshootsViewRow createRow(Map<String, dynamic> data) =>
      PhotoshootsViewRow(data);
}

class PhotoshootsViewRow extends SupabaseDataRow {
  PhotoshootsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PhotoshootsViewTable();

  String? get moodboardId => getField<String>('moodboard_id');
  set moodboardId(String? value) => setField<String>('moodboard_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  DateTime? get mdbShootDate => getField<DateTime>('mdb_shoot_date');
  set mdbShootDate(DateTime? value) =>
      setField<DateTime>('mdb_shoot_date', value);
}
