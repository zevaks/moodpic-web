import '../database.dart';

class TestersTable extends SupabaseTable<TestersRow> {
  @override
  String get tableName => 'testers';

  @override
  TestersRow createRow(Map<String, dynamic> data) => TestersRow(data);
}

class TestersRow extends SupabaseDataRow {
  TestersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TestersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);
}
