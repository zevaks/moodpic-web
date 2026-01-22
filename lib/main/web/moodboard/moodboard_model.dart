import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'moodboard_widget.dart' show MoodboardWidget;
import 'package:flutter/material.dart';

class MoodboardModel extends FlutterFlowModel<MoodboardWidget> {
  ///  Local state fields for this page.

  bool isPageLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in Moodboard widget.
  List<PublicMoodboardsViewRow>? getMoodbaord;
  // State field(s) for Checkbox widget.
  Map<dynamic, bool> checkboxValueMap = {};
  List<dynamic> get checkboxCheckedItems =>
      checkboxValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
