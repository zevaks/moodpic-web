import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'success_widget.dart' show SuccessWidget;
import 'package:flutter/material.dart';

class SuccessModel extends FlutterFlowModel<SuccessWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for FlexiMainColumn widget.
  ScrollController? flexiMainColumnScrollController;
  // State field(s) for ColumnContent widget.
  ScrollController? columnContentScrollController;

  @override
  void initState(BuildContext context) {
    flexiMainColumnScrollController = ScrollController();
    columnContentScrollController = ScrollController();
  }

  @override
  void dispose() {
    flexiMainColumnScrollController?.dispose();
    columnContentScrollController?.dispose();
  }
}
