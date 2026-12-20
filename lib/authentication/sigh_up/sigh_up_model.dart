import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sigh_up_widget.dart' show SighUpWidget;
import 'package:flutter/material.dart';

class SighUpModel extends FlutterFlowModel<SighUpWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите электронную почту';
    }

    if (val.length < 2) {
      return 'Минимально 2 знака';
    }
    if (val.length > 30) {
      return 'Максимально 30 знаков';
    }

    return null;
  }

  // State field(s) for Password widget.
  late FocusNode passwordPasswordVisibilityFocusNode;
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите пароль';
    }

    if (val.length < 6) {
      return 'Минимально 6 знаков';
    }
    if (val.length > 16) {
      return 'Максимально 16 знаков';
    }

    return null;
  }

  // State field(s) for confirmPassword widget.
  late FocusNode confirmPasswordPasswordVisibilityFocusNode;
  FocusNode? confirmPasswordFocusNode;
  TextEditingController? confirmPasswordTextController;
  late bool confirmPasswordVisibility;
  String? Function(BuildContext, String?)?
      confirmPasswordTextControllerValidator;
  String? _confirmPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите пароль';
    }

    if (val.length < 6) {
      return 'Минимально 6 знаков';
    }
    if (val.length > 16) {
      return 'Максимально 16 знаков';
    }

    return null;
  }

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ConstantsRow>? promo;
  // Stores action output result for [Custom Action - generateGuestUid] action in Button widget.
  String? guestUID2;
  // Stores action output result for [Backend Call - API (Merge guest cart)] action in Button widget.
  ApiCallResponse? apiResultMergeGuestCart;

  @override
  void initState(BuildContext context) {
    emailTextControllerValidator = _emailTextControllerValidator;
    passwordPasswordVisibilityFocusNode = FocusNode();
    passwordVisibility = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
    confirmPasswordPasswordVisibilityFocusNode = FocusNode();
    confirmPasswordVisibility = false;
    confirmPasswordTextControllerValidator =
        _confirmPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
    passwordPasswordVisibilityFocusNode.dispose();
    confirmPasswordFocusNode?.dispose();
    confirmPasswordTextController?.dispose();
    confirmPasswordPasswordVisibilityFocusNode.dispose();
  }
}
