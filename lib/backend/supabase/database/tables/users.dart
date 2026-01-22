import '../database.dart';

class UsersTable extends SupabaseTable<UsersRow> {
  @override
  String get tableName => 'users';

  @override
  UsersRow createRow(Map<String, dynamic> data) => UsersRow(data);
}

class UsersRow extends SupabaseDataRow {
  UsersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersTable();

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  String? get instaNickname => getField<String>('insta_nickname');
  set instaNickname(String? value) => setField<String>('insta_nickname', value);

  int? get photoExperience => getField<int>('photo_experience');
  set photoExperience(int? value) => setField<int>('photo_experience', value);

  String? get defaultPrice => getField<String>('default_price');
  set defaultPrice(String? value) => setField<String>('default_price', value);

  bool get isPolicyAccepted => getField<bool>('is_policy_accepted')!;
  set isPolicyAccepted(bool value) =>
      setField<bool>('is_policy_accepted', value);

  bool get isTermsAccepted => getField<bool>('is_terms_accepted')!;
  set isTermsAccepted(bool value) => setField<bool>('is_terms_accepted', value);

  String get applicationLanguage => getField<String>('application_language')!;
  set applicationLanguage(String value) =>
      setField<String>('application_language', value);

  bool get newsletter => getField<bool>('newsletter')!;
  set newsletter(bool value) => setField<bool>('newsletter', value);

  bool get pushNotifications => getField<bool>('push_notifications')!;
  set pushNotifications(bool value) =>
      setField<bool>('push_notifications', value);

  bool get isGoogleCalendarSynced =>
      getField<bool>('is_google_calendar_synced')!;
  set isGoogleCalendarSynced(bool value) =>
      setField<bool>('is_google_calendar_synced', value);

  bool get isAppleCalendarSynced => getField<bool>('is_apple_calendar_synced')!;
  set isAppleCalendarSynced(bool value) =>
      setField<bool>('is_apple_calendar_synced', value);

  bool get isDecommissioned => getField<bool>('is_decommissioned')!;
  set isDecommissioned(bool value) =>
      setField<bool>('is_decommissioned', value);
}
