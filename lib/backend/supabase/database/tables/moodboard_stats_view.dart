import '../database.dart';

class MoodboardStatsViewTable extends SupabaseTable<MoodboardStatsViewRow> {
  @override
  String get tableName => 'moodboard_stats_view';

  @override
  MoodboardStatsViewRow createRow(Map<String, dynamic> data) =>
      MoodboardStatsViewRow(data);
}

class MoodboardStatsViewRow extends SupabaseDataRow {
  MoodboardStatsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MoodboardStatsViewTable();

  String? get moodboardId => getField<String>('moodboard_id');
  set moodboardId(String? value) => setField<String>('moodboard_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get mdbTitle => getField<String>('mdb_title');
  set mdbTitle(String? value) => setField<String>('mdb_title', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get sectionCount => getField<int>('section_count');
  set sectionCount(int? value) => setField<int>('section_count', value);

  int? get detailCount => getField<int>('detail_count');
  set detailCount(int? value) => setField<int>('detail_count', value);

  int? get imageCount => getField<int>('image_count');
  set imageCount(int? value) => setField<int>('image_count', value);
}
