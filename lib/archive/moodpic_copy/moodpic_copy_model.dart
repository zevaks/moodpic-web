import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'moodpic_copy_widget.dart' show MoodpicCopyWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class MoodpicCopyModel extends FlutterFlowModel<MoodpicCopyWidget> {
  ///  Local state fields for this page.

  bool isPageLoading = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for FlexiMainColumn widget.
  ScrollController? flexiMainColumnScrollController;
  // State field(s) for ColumnContent widget.
  ScrollController? columnContentScrollController;
  // State field(s) for FAQ widget.
  ScrollController? faqScrollController;
  // State field(s) for Question1 widget.
  late ExpandableController question1ExpandableController;

  // State field(s) for Question2 widget.
  late ExpandableController question2ExpandableController;

  // State field(s) for Question3 widget.
  late ExpandableController question3ExpandableController;

  // State field(s) for Question4 widget.
  late ExpandableController question4ExpandableController;

  // State field(s) for Question5 widget.
  late ExpandableController question5ExpandableController;

  // State field(s) for Question6 widget.
  late ExpandableController question6ExpandableController;

  // State field(s) for Question7 widget.
  late ExpandableController question7ExpandableController;

  // State field(s) for Question8 widget.
  late ExpandableController question8ExpandableController;

  @override
  void initState(BuildContext context) {
    flexiMainColumnScrollController = ScrollController();
    columnContentScrollController = ScrollController();
    faqScrollController = ScrollController();
  }

  @override
  void dispose() {
    flexiMainColumnScrollController?.dispose();
    columnContentScrollController?.dispose();
    faqScrollController?.dispose();
    question1ExpandableController.dispose();
    question2ExpandableController.dispose();
    question3ExpandableController.dispose();
    question4ExpandableController.dispose();
    question5ExpandableController.dispose();
    question6ExpandableController.dispose();
    question7ExpandableController.dispose();
    question8ExpandableController.dispose();
  }
}
