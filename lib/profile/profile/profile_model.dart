import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  Local state fields for this page.

  bool aboutExpanded = false;

  bool infoExpanded = false;

  bool ingredientsExpanded = false;

  bool deliveryExpanded = false;

  double sumPosition = 0.0;

  double sumPositionFullprice = 0.0;

  int count = 0;

  CartItemsDetailsRow? cartItem;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getCurrentVersion] action in Profile widget.
  String? currentVersion;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
  }
}
