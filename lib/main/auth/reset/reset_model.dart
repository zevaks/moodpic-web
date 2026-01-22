import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reset_widget.dart' show ResetWidget;
import 'package:flutter/material.dart';

class ResetModel extends FlutterFlowModel<ResetWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for FlexiMainColumn widget.
  ScrollController? flexiMainColumnScrollController;
  // State field(s) for ColumnContent widget.
  ScrollController? columnContentScrollController;
  // State field(s) for NewPassword widget.
  FocusNode? newPasswordFocusNode;
  TextEditingController? newPasswordTextController;
  late bool newPasswordVisibility;
  String? Function(BuildContext, String?)? newPasswordTextControllerValidator;
  String? _newPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3jjhk80e' /* Новый пароль обязателен */,
      );
    }

    if (val.length > 30) {
      return FFLocalizations.of(context).getText(
        'y9utirh5' /* Максимум 30 символов */,
      );
    }

    return null;
  }

  // State field(s) for ConfirmPassword widget.
  FocusNode? confirmPasswordFocusNode;
  TextEditingController? confirmPasswordTextController;
  late bool confirmPasswordVisibility;
  String? Function(BuildContext, String?)?
      confirmPasswordTextControllerValidator;
  String? _confirmPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '90tb8tq2' /* Подтвердите пароль обязателен */,
      );
    }

    if (val.length > 30) {
      return FFLocalizations.of(context).getText(
        '0isw0ngp' /* Максимум 30 символов */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - updatePassword] action in Button widget.
  bool? passwordUpdated;

  @override
  void initState(BuildContext context) {
    flexiMainColumnScrollController = ScrollController();
    columnContentScrollController = ScrollController();
    newPasswordVisibility = false;
    newPasswordTextControllerValidator = _newPasswordTextControllerValidator;
    confirmPasswordVisibility = false;
    confirmPasswordTextControllerValidator =
        _confirmPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    flexiMainColumnScrollController?.dispose();
    columnContentScrollController?.dispose();
    newPasswordFocusNode?.dispose();
    newPasswordTextController?.dispose();

    confirmPasswordFocusNode?.dispose();
    confirmPasswordTextController?.dispose();
  }
}
