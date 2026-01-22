import '../database.dart';

class PushNotificationsTable extends SupabaseTable<PushNotificationsRow> {
  @override
  String get tableName => 'push_notifications';

  @override
  PushNotificationsRow createRow(Map<String, dynamic> data) =>
      PushNotificationsRow(data);
}

class PushNotificationsRow extends SupabaseDataRow {
  PushNotificationsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PushNotificationsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);
}
