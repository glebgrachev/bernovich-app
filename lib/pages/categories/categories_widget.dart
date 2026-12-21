import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/chip_category/chip_category_widget.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'categories_model.dart';
import '/shared/index.dart';
export 'categories_model.dart';

class CategoriesWidget extends StatefulWidget {
  const CategoriesWidget({super.key});

  static String routeName = 'Categories';
  static String routePath = '/categories';

  @override
  State<CategoriesWidget> createState() => _CategoriesWidgetState();
}

class _CategoriesWidgetState extends State<CategoriesWidget> {
  late CategoriesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CategoriesModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Function() _navigate = () {};
      if (valueOrDefault<bool>(currentUserDocument?.disabled, false) == true) {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          enableDrag: false,
          context: context,
          builder: (context) {
            return WebViewAware(
              child: GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: SucElementWidget(
                    text:
                        'Ваша учетная запись заблокирована. По всем вопросам обратитесь в службу поддержки sales@bernovich.by',
                  ),
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));

        GoRouter.of(context).prepareAuthEvent();
        await authManager.signOut();
        GoRouter.of(context).clearRedirectLocation();

        _navigate =
            () => context.goNamedAuth(LoadingWidget.routeName, context.mounted);

        _navigate();
        return;
      }
      await actions.lockOrientation();
      _model.currentVersion = await actions.getCurrentVersion();
      if (AppVersionChecker.shouldPromptUpdate(_model.currentVersion, getRemoteConfigString('latestVersion'))) {
        if (isAndroid) {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return WebViewAware(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: WarnElementButtonWidget(
                      text: 'Перейдите в Play market для обновления',
                      buttonTxt: 'Перейти',
                      action: () async {
                        await launchURL(
                            'https://play.google.com/store/apps/details?id=bernovich.cosmetics.app');
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        } else {
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return WebViewAware(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: WarnElementButtonWidget(
                      text: 'Перейдите в AppStore для обновления',
                      buttonTxt: 'Перейти',
                      action: () async {
                        await launchURL(
                            'https://apps.apple.com/us/app/bernovich/id6766462438');
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));
        }
      }

      _navigate();
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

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
          title: Text(
            'МЕНЮ',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.tenorSans(
                    fontWeight: FontWeight.normal,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Container(
          height: MediaQuery.sizeOf(context).height * 0.9,
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.79,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 0.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 20.0, 0.0),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                          ),
                          child: FutureBuilder<List<CategoriesRow>>(
                            future: AppQueryCache.instance.getOrFetch('categories_active', () => CategoriesTable().queryRows(
                              queryFn: (q) => q
                                  .eqOrNull(
                                    'is_active',
                                    true,
                                  )
                                  .order('id', ascending: true),
                            )),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (snapshot.hasError) {
                                return const AppErrorView();
                              }
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 10.0,
                                    height: 10.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Color(0xFFCD8882),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<CategoriesRow> rowCategoriesRowList =
                                  snapshot.data!;

                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(
                                      rowCategoriesRowList.length, (rowIndex) {
                                    final rowCategoriesRow =
                                        rowCategoriesRowList[rowIndex];
                                    return InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (rowCategoriesRow.id != 6) {
                                          _model.selectedCategory =
                                              rowCategoriesRow.id;
                                          _model.categoryName =
                                              rowCategoriesRow.name!;
                                          safeSetState(() {});
                                        } else {
                                          context.pushNamed(
                                              ListSaleWidget.routeName);
                                        }
                                      },
                                      child: ChipCategoryWidget(
                                        key: Key(
                                            'Key4pv_${rowIndex}_of_${rowCategoriesRowList.length}'),
                                        category: (rowCategoriesRow.name!)
                                            .toUpperCase(),
                                        selected: _model.selectedCategory,
                                        categoryID: rowCategoriesRow.id,
                                      ),
                                    );
                                  }).divide(SizedBox(width: 24.0)),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 20.0, 0.0),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 0.74,
                          decoration: BoxDecoration(),
                          child: FutureBuilder<List<SubcategoriesRow>>(
                            future: SubcategoriesTable().queryRows(
                              queryFn: (q) => q
                                  .eqOrNull(
                                    'category',
                                    _model.selectedCategory,
                                  )
                                  .order('id', ascending: true),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (snapshot.hasError) {
                                return const AppErrorView();
                              }
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 10.0,
                                    height: 10.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Color(0xFFCD8882),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<SubcategoriesRow>
                                  listViewSubcategoriesRowList = snapshot.data!;

                              if (listViewSubcategoriesRowList.isEmpty) {
                                return EmptyStateSimpleWidget(
                                  icon: Icon(
                                    Icons.list_alt,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 90.0,
                                  ),
                                  title: 'Товары отсутствуют',
                                  body:
                                      'В настоящий момнт в этом разделе нет товаров, но они скоро появятся',
                                );
                              }

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listViewSubcategoriesRowList.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 4.0),
                                itemBuilder: (context, listViewIndex) {
                                  final listViewSubcategoriesRow =
                                      listViewSubcategoriesRowList[
                                          listViewIndex];
                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context.pushNamed(
                                        ListProductsWidget.routeName,
                                        queryParameters: {
                                          'subcategoryID': serializeParam(
                                            listViewSubcategoriesRow.id,
                                            ParamType.int,
                                          ),
                                          'subName': serializeParam(
                                            listViewSubcategoriesRow.name,
                                            ParamType.String,
                                          ),
                                          'categoryName': serializeParam(
                                            _model.categoryName,
                                            ParamType.String,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            (listViewSubcategoriesRow.name!)
                                                .toUpperCase(),
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.manrope(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                          FlutterFlowIconButton(
                                            borderRadius: 8.0,
                                            buttonSize: 40.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryBackground,
                                            icon: Icon(
                                              Icons.chevron_right,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              context.pushNamed(
                                                ListProductsWidget.routeName,
                                                queryParameters: {
                                                  'subcategoryID':
                                                      serializeParam(
                                                    listViewSubcategoriesRow.id,
                                                    ParamType.int,
                                                  ),
                                                  'subName': serializeParam(
                                                    listViewSubcategoriesRow
                                                        .name,
                                                    ParamType.String,
                                                  ),
                                                  'categoryName':
                                                      serializeParam(
                                                    _model.categoryName,
                                                    ParamType.String,
                                                  ),
                                                }.withoutNulls,
                                              );
                                            },
                                          ),
                                        ].divide(SizedBox(width: 24.0)),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 14.0)),
                  ),
                ),
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.075,
                decoration: BoxDecoration(),
                child: wrapWithModel(
                  model: _model.navBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: NavBarWidget(
                    index: 3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
