import '../database.dart';

class UserStatsViewTable extends SupabaseTable<UserStatsViewRow> {
  @override
  String get tableName => 'user_stats_view';

  @override
  UserStatsViewRow createRow(Map<String, dynamic> data) =>
      UserStatsViewRow(data);
}

class UserStatsViewRow extends SupabaseDataRow {
  UserStatsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserStatsViewTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  int? get moodboardCount => getField<int>('moodboard_count');
  set moodboardCount(int? value) => setField<int>('moodboard_count', value);

  int? get folderCount => getField<int>('folder_count');
  set folderCount(int? value) => setField<int>('folder_count', value);

  DateTime? get lastMoodboardCreated =>
      getField<DateTime>('last_moodboard_created');
  set lastMoodboardCreated(DateTime? value) =>
      setField<DateTime>('last_moodboard_created', value);

  DateTime? get userCreatedAt => getField<DateTime>('user_created_at');
  set userCreatedAt(DateTime? value) =>
      setField<DateTime>('user_created_at', value);
}
