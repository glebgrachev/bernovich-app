import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'list_promocodes_widget.dart' show ListPromocodesWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class ListPromocodesModel extends FlutterFlowModel<ListPromocodesWidget> {
  ///  Local state fields for this page.

  BonusProCupon? selected = BonusProCupon.bonus;

  bool useProPromo = false;

  ///  State fields for stateful widgets in this page.

  final formKey6 = GlobalKey<FormState>();
  final formKey11 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey10 = GlobalKey<FormState>();
  final formKey7 = GlobalKey<FormState>();
  final formKey8 = GlobalKey<FormState>();
  final formKey12 = GlobalKey<FormState>();
  final formKey5 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey9 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Query Rows] action in List_promocodes widget.
  List<UsersRow>? userData;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for Pro_promocode widget.
  FocusNode? proPromocodeFocusNode;
  TextEditingController? proPromocodeTextController;
  String? Function(BuildContext, String?)? proPromocodeTextControllerValidator;
  String? _proPromocodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Реферальный код';
    }

    if (val.length < 6) {
      return 'Введите 6 знаков';
    }
    if (val.length > 6) {
      return 'Maximum 6 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (bePaidCheckout)] action in Button widget.
  ApiCallResponse? paymentUrl;
  // Stores action output result for [Backend Call - API (YooKassa Timeweb)] action in Button widget.
  ApiCallResponse? ukassaUrl;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  OrdersRow? newOrder;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ProPromocodesRow>? promoOwner;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ProPromocodesRow>? proPromocodes;
  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите имя';
    }

    if (val.length < 2) {
      return 'Минимально 2 знака';
    }
    if (val.length > 30) {
      return 'Максимально 30 знаков';
    }

    return null;
  }

  // State field(s) for Nickname widget.
  FocusNode? nicknameFocusNode;
  TextEditingController? nicknameTextController;
  String? Function(BuildContext, String?)? nicknameTextControllerValidator;
  String? _nicknameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите имя';
    }

    if (val.length < 2) {
      return 'Минимально 2 знака';
    }
    if (val.length > 30) {
      return 'Максимально 30 знаков';
    }

    return null;
  }

  // State field(s) for Country widget.
  FocusNode? countryFocusNode;
  TextEditingController? countryTextController;
  String? Function(BuildContext, String?)? countryTextControllerValidator;
  String? _countryTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите фамилию';
    }

    if (val.length < 2) {
      return 'Минимально 2 знака';
    }
    if (val.length > 30) {
      return 'Максимально 30 знаков';
    }

    return null;
  }

  // State field(s) for Phone widget.
  FocusNode? phoneFocusNode;
  TextEditingController? phoneTextController;
  late MaskTextInputFormatter phoneMask;
  String? Function(BuildContext, String?)? phoneTextControllerValidator;
  String? _phoneTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите номер телефона';
    }

    if (val.length < 12) {
      return 'Минимально 12 знаков';
    }
    if (val.length > 16) {
      return 'Максимально 16 знаков';
    }

    return null;
  }

  // State field(s) for Promo widget.
  FocusNode? promoFocusNode;
  TextEditingController? promoTextController;
  String? Function(BuildContext, String?)? promoTextControllerValidator;
  String? _promoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Введите номер телефона';
    }

    if (val.length < 15) {
      return 'Минимально 12 знаков';
    }
    if (val.length > 16) {
      return 'Максимально 16 знаков';
    }

    return null;
  }

  // State field(s) for YouTube widget.
  FocusNode? youTubeFocusNode;
  TextEditingController? youTubeTextController;
  String? Function(BuildContext, String?)? youTubeTextControllerValidator;
  // State field(s) for VK widget.
  FocusNode? vkFocusNode;
  TextEditingController? vkTextController;
  String? Function(BuildContext, String?)? vkTextControllerValidator;
  // State field(s) for Instagram widget.
  FocusNode? instagramFocusNode;
  TextEditingController? instagramTextController;
  String? Function(BuildContext, String?)? instagramTextControllerValidator;
  // State field(s) for Telegram widget.
  FocusNode? telegramFocusNode;
  TextEditingController? telegramTextController;
  String? Function(BuildContext, String?)? telegramTextControllerValidator;
  // State field(s) for Other1 widget.
  FocusNode? other1FocusNode;
  TextEditingController? other1TextController;
  String? Function(BuildContext, String?)? other1TextControllerValidator;
  // State field(s) for Other2 widget.
  FocusNode? other2FocusNode;
  TextEditingController? other2TextController;
  String? Function(BuildContext, String?)? other2TextControllerValidator;

  @override
  void initState(BuildContext context) {
    proPromocodeTextControllerValidator = _proPromocodeTextControllerValidator;
    nameTextControllerValidator = _nameTextControllerValidator;
    nicknameTextControllerValidator = _nicknameTextControllerValidator;
    countryTextControllerValidator = _countryTextControllerValidator;
    phoneTextControllerValidator = _phoneTextControllerValidator;
    promoTextControllerValidator = _promoTextControllerValidator;
  }

  @override
  void dispose() {
    proPromocodeFocusNode?.dispose();
    proPromocodeTextController?.dispose();

    nameFocusNode?.dispose();
    nameTextController?.dispose();

    nicknameFocusNode?.dispose();
    nicknameTextController?.dispose();

    countryFocusNode?.dispose();
    countryTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();

    promoFocusNode?.dispose();
    promoTextController?.dispose();

    youTubeFocusNode?.dispose();
    youTubeTextController?.dispose();

    vkFocusNode?.dispose();
    vkTextController?.dispose();

    instagramFocusNode?.dispose();
    instagramTextController?.dispose();

    telegramFocusNode?.dispose();
    telegramTextController?.dispose();

    other1FocusNode?.dispose();
    other1TextController?.dispose();

    other2FocusNode?.dispose();
    other2TextController?.dispose();
  }
}
