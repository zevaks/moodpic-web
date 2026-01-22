import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'mdbdev_widget.dart' show MdbdevWidget;
import 'package:flutter/material.dart';

class MdbdevModel extends FlutterFlowModel<MdbdevWidget> {
  ///  Local state fields for this page.

  bool isPageLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in MDBDEV widget.
  List<PublicMdbDevViewRow>? getMoodbaord;
  // State field(s) for Checkbox widget.
  Map<dynamic, bool> checkboxValueMap = {};
  List<dynamic> get checkboxCheckedItems =>
      checkboxValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
