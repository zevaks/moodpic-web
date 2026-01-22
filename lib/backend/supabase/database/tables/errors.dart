import '../database.dart';

class ErrorsTable extends SupabaseTable<ErrorsRow> {
  @override
  String get tableName => 'errors';

  @override
  ErrorsRow createRow(Map<String, dynamic> data) => ErrorsRow(data);
}

class ErrorsRow extends SupabaseDataRow {
  ErrorsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ErrorsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get action => getField<String>('action');
  set action(String? value) => setField<String>('action', value);

  String? get onPage => getField<String>('on_page');
  set onPage(String? value) => setField<String>('on_page', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);

  String? get errorCode => getField<String>('error_code');
  set errorCode(String? value) => setField<String>('error_code', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get otherInfo => getField<String>('other_info');
  set otherInfo(String? value) => setField<String>('other_info', value);

  dynamic get inJsonFormat => getField<dynamic>('in_json_format');
  set inJsonFormat(dynamic value) =>
      setField<dynamic>('in_json_format', value);
}
