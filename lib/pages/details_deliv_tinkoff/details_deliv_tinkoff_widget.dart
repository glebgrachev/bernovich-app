import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'details_deliv_tinkoff_model.dart';
export 'details_deliv_tinkoff_model.dart';

class DetailsDelivTinkoffWidget extends StatefulWidget {
  const DetailsDelivTinkoffWidget({
    super.key,
    required this.statusUrl,
  });

  final String? statusUrl;

  static String routeName = 'DetailsDelivTinkoff';
  static String routePath = '/detailsDelivTinkoff';

  @override
  State<DetailsDelivTinkoffWidget> createState() =>
      _DetailsDelivTinkoffWidgetState();
}

class _DetailsDelivTinkoffWidgetState extends State<DetailsDelivTinkoffWidget> {
  late DetailsDelivTinkoffModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetailsDelivTinkoffModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 54.0,
            icon: Icon(
              Icons.chevron_left,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            'ОТСЛЕЖИВАНИЕ ОТПРАВЛЕНИЯ',
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  font: GoogleFonts.tenorSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              FlutterFlowWebView(
                content: widget.statusUrl!,
                bypass: false,
                height: MediaQuery.sizeOf(context).height * 0.85,
                verticalScroll: false,
                horizontalScroll: false,
              ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ),
      ),
    );
  }
}
