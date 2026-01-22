import '../database.dart';

class SectionsTable extends SupabaseTable<SectionsRow> {
  @override
  String get tableName => 'sections';

  @override
  SectionsRow createRow(Map<String, dynamic> data) => SectionsRow(data);
}

class SectionsRow extends SupabaseDataRow {
  SectionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SectionsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get moodboardId => getField<String>('moodboard_id')!;
  set moodboardId(String value) => setField<String>('moodboard_id', value);

  String get title => getField<String>('title')!;
  set title(String value) => setField<String>('title', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get idxOrder => getField<int>('idx_order');
  set idxOrder(int? value) => setField<int>('idx_order', value);
}
