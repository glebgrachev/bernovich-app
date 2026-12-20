import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'end_signup_widget.dart' show EndSignupWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EndSignupModel extends FlutterFlowModel<EndSignupWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for TextFieldName widget.
  FocusNode? textFieldNameFocusNode;
  TextEditingController? textFieldNameTextController;
  String? Function(BuildContext, String?)? textFieldNameTextControllerValidator;
  String? _textFieldNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Поле обязательно для заполнения';
    }

    if (val.length < 2) {
      return 'Имя должно содержать не менее 2 символов';
    }
    if (val.length > 30) {
      return 'Длина имени не должна превышать 30 символов';
    }
    if (!RegExp(
            '^[A-Za-zА-Яа-яЁё]+(-[A-Za-zА-Яа-яЁё]+)?( [A-Za-zА-Яа-яЁё]+(-[A-Za-zА-Яа-яЁё]+)?)?\$')
        .hasMatch(val)) {
      return 'Пожалуйста, используйте только буквы и дефисы в имени и фамилии';
    }
    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController2;
  late MaskTextInputFormatter textFieldMask;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите телефон';
    }

    if (val.length < 15) {
      return 'Минимально 11 знаков';
    }
    if (val.length > 16) {
      return 'Максимально 16 знаков';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    textFieldNameTextControllerValidator =
        _textFieldNameTextControllerValidator;
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldNameFocusNode?.dispose();
    textFieldNameTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController2?.dispose();
  }
}
