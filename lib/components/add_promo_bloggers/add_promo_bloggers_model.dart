import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_promo_bloggers_widget.dart' show AddPromoBloggersWidget;
import 'package:flutter/material.dart';

class AddPromoBloggersModel extends FlutterFlowModel<AddPromoBloggersWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Blogger_promocode widget.
  FocusNode? bloggerPromocodeFocusNode;
  TextEditingController? bloggerPromocodeTextController;
  String? Function(BuildContext, String?)?
      bloggerPromocodeTextControllerValidator;
  String? _bloggerPromocodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Реферальный код';
    }

    if (val.length < 6) {
      return 'Введите 6 знаков';
    }
    if (val.length > 40) {
      return 'Maximum 40 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PromoBloggersRow>? blogerPromocodes;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PromocodesRow>? promoExists;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PromoBloggersRow>? blogerData;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  PromocodesRow? newPromo;

  @override
  void initState(BuildContext context) {
    bloggerPromocodeTextControllerValidator =
        _bloggerPromocodeTextControllerValidator;
  }

  @override
  void dispose() {
    bloggerPromocodeFocusNode?.dispose();
    bloggerPromocodeTextController?.dispose();
  }
}
