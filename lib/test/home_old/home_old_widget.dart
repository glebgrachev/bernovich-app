import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/category_component/category_component_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:provider/provider.dart';
import 'home_old_model.dart';
export 'home_old_model.dart';

class HomeOldWidget extends StatefulWidget {
  const HomeOldWidget({super.key});

  static String routeName = 'Home_old';
  static String routePath = '/homeOld';

  @override
  State<HomeOldWidget> createState() => _HomeOldWidgetState();
}

class _HomeOldWidgetState extends State<HomeOldWidget> {
  late HomeOldModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeOldModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
      await UsersTable().update(
        data: {
          'last_active_time': supaSerialize<DateTime>(getCurrentTimestamp),
        },
        matchingRows: (rows) => rows.eqOrNull(
          'firebase_uid',
          currentUserUid,
        ),
      );
      _model.cartItemsCount = await UsersWithOrdersTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'firebase_uid',
          currentUserUid,
        ),
      );
      await Future.delayed(
        Duration(
          milliseconds: 300,
        ),
      );
      FFAppState().cartItemsCount = valueOrDefault<int>(
        _model.cartItemsCount?.firstOrNull?.cartItems,
        0,
      );
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }
  }

  @override
  void dispose() {
    _model.dispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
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
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 40.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context.pushNamed(HomeWidget.routeName);
                            },
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 28.0,
                              decoration: BoxDecoration(),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/images/logo_text.png',
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 28.0,
                                  fit: BoxFit.contain,
                                  alignment: Alignment(0.0, -1.0),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.77,
                        decoration: BoxDecoration(),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 0.0, 0.0),
                                  child: FutureBuilder<
                                      List<
                                          SubcategoriesWithActiveProductCountRow>>(
                                    future:
                                        SubcategoriesWithActiveProductCountTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'category',
                                            1,
                                          )
                                          .eqOrNull(
                                            'is_active',
                                            true,
                                          )
                                          .order('id', ascending: true),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0x00F9CAC6),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<SubcategoriesWithActiveProductCountRow>
                                          rowSubcategoriesWithActiveProductCountRowList =
                                          snapshot.data!;

                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                                  rowSubcategoriesWithActiveProductCountRowList
                                                      .length, (rowIndex) {
                                            final rowSubcategoriesWithActiveProductCountRow =
                                                rowSubcategoriesWithActiveProductCountRowList[
                                                    rowIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  ListProductsWidget.routeName,
                                                  queryParameters: {
                                                    'subcategoryID':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .id,
                                                      ParamType.int,
                                                    ),
                                                    'subName': serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .name,
                                                      ParamType.String,
                                                    ),
                                                    'categoryName':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .categoryName,
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: CategoryComponentWidget(
                                                key: Key(
                                                    'Key6f2_${rowIndex}_of_${rowSubcategoriesWithActiveProductCountRowList.length}'),
                                                subcategoryRow:
                                                    rowSubcategoriesWithActiveProductCountRow,
                                              ),
                                            );
                                          })
                                              .divide(SizedBox(width: 10.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 0.0, 0.0),
                                  child: FutureBuilder<
                                      List<
                                          SubcategoriesWithActiveProductCountRow>>(
                                    future:
                                        SubcategoriesWithActiveProductCountTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'category',
                                            2,
                                          )
                                          .eqOrNull(
                                            'is_active',
                                            true,
                                          )
                                          .order('id', ascending: true),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0x00F9CAC6),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<SubcategoriesWithActiveProductCountRow>
                                          rowSubcategoriesWithActiveProductCountRowList =
                                          snapshot.data!;

                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                                  rowSubcategoriesWithActiveProductCountRowList
                                                      .length, (rowIndex) {
                                            final rowSubcategoriesWithActiveProductCountRow =
                                                rowSubcategoriesWithActiveProductCountRowList[
                                                    rowIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  ListProductsWidget.routeName,
                                                  queryParameters: {
                                                    'subcategoryID':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .id,
                                                      ParamType.int,
                                                    ),
                                                    'subName': serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .name,
                                                      ParamType.String,
                                                    ),
                                                    'categoryName':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .categoryName,
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: CategoryComponentWidget(
                                                key: Key(
                                                    'Keyuep_${rowIndex}_of_${rowSubcategoriesWithActiveProductCountRowList.length}'),
                                                subcategoryRow:
                                                    rowSubcategoriesWithActiveProductCountRow,
                                              ),
                                            );
                                          })
                                              .divide(SizedBox(width: 10.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 200.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: FutureBuilder<List<BannersRow>>(
                                  future: BannersTable().queryRows(
                                    queryFn: (q) => q,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 10.0,
                                          height: 10.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              Color(0x00F9CAC6),
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<BannersRow> rowBannersRowList =
                                        snapshot.data!;

                                    return SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: List.generate(
                                            rowBannersRowList.length,
                                            (rowIndex) {
                                          final rowBannersRow =
                                              rowBannersRowList[rowIndex];
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(1.0),
                                            child: CachedNetworkImage(
                                              fadeInDuration:
                                                  Duration(milliseconds: 100),
                                              fadeOutDuration:
                                                  Duration(milliseconds: 100),
                                              imageUrl: rowBannersRow.image!,
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 200.0,
                                              fit: BoxFit.cover,
                                            ),
                                          );
                                        }).divide(SizedBox(width: 10.0)),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 0.0, 0.0),
                                  child: FutureBuilder<
                                      List<
                                          SubcategoriesWithActiveProductCountRow>>(
                                    future:
                                        SubcategoriesWithActiveProductCountTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'category',
                                            3,
                                          )
                                          .eqOrNull(
                                            'is_active',
                                            true,
                                          )
                                          .order('id', ascending: true),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0x00F9CAC6),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<SubcategoriesWithActiveProductCountRow>
                                          rowSubcategoriesWithActiveProductCountRowList =
                                          snapshot.data!;

                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                                  rowSubcategoriesWithActiveProductCountRowList
                                                      .length, (rowIndex) {
                                            final rowSubcategoriesWithActiveProductCountRow =
                                                rowSubcategoriesWithActiveProductCountRowList[
                                                    rowIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  ListProductsWidget.routeName,
                                                  queryParameters: {
                                                    'subcategoryID':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .id,
                                                      ParamType.int,
                                                    ),
                                                    'subName': serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .name,
                                                      ParamType.String,
                                                    ),
                                                    'categoryName':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .categoryName,
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: CategoryComponentWidget(
                                                key: Key(
                                                    'Key6uj_${rowIndex}_of_${rowSubcategoriesWithActiveProductCountRowList.length}'),
                                                subcategoryRow:
                                                    rowSubcategoriesWithActiveProductCountRow,
                                              ),
                                            );
                                          })
                                              .divide(SizedBox(width: 10.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 0.0, 0.0),
                                  child: FutureBuilder<
                                      List<
                                          SubcategoriesWithActiveProductCountRow>>(
                                    future:
                                        SubcategoriesWithActiveProductCountTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'category',
                                            4,
                                          )
                                          .eqOrNull(
                                            'is_active',
                                            true,
                                          )
                                          .order('id', ascending: true),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0x00F9CAC6),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<SubcategoriesWithActiveProductCountRow>
                                          rowSubcategoriesWithActiveProductCountRowList =
                                          snapshot.data!;

                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                                  rowSubcategoriesWithActiveProductCountRowList
                                                      .length, (rowIndex) {
                                            final rowSubcategoriesWithActiveProductCountRow =
                                                rowSubcategoriesWithActiveProductCountRowList[
                                                    rowIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.pushNamed(
                                                  ListProductsWidget.routeName,
                                                  queryParameters: {
                                                    'subcategoryID':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .id,
                                                      ParamType.int,
                                                    ),
                                                    'subName': serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .name,
                                                      ParamType.String,
                                                    ),
                                                    'categoryName':
                                                        serializeParam(
                                                      rowSubcategoriesWithActiveProductCountRow
                                                          .categoryName,
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              },
                                              child: CategoryComponentWidget(
                                                key: Key(
                                                    'Keyrzg_${rowIndex}_of_${rowSubcategoriesWithActiveProductCountRowList.length}'),
                                                subcategoryRow:
                                                    rowSubcategoriesWithActiveProductCountRow,
                                              ),
                                            );
                                          })
                                              .divide(SizedBox(width: 10.0))
                                              .addToEnd(SizedBox(width: 20.0)),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 200.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: FutureBuilder<List<BannersRow>>(
                                  future: BannersTable().queryRows(
                                    queryFn: (q) => q,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 10.0,
                                          height: 10.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              Color(0x00F9CAC6),
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<BannersRow> rowBannersRowList =
                                        snapshot.data!;

                                    return SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: List.generate(
                                            rowBannersRowList.length,
                                            (rowIndex) {
                                          final rowBannersRow =
                                              rowBannersRowList[rowIndex];
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(1.0),
                                            child: CachedNetworkImage(
                                              fadeInDuration:
                                                  Duration(milliseconds: 100),
                                              fadeOutDuration:
                                                  Duration(milliseconds: 100),
                                              imageUrl: rowBannersRow.image!,
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 200.0,
                                              fit: BoxFit.cover,
                                            ),
                                          );
                                        }).divide(SizedBox(width: 10.0)),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 20.0, 0.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(1.0),
                                          child: Image.asset(
                                            'assets/images/Logo_Bernovich_GothamFont.png',
                                            width: 200.0,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'СИМВОЛОМ ',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMediumFamily,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMediumIsCustom,
                                                      ),
                                            ),
                                            TextSpan(
                                              text:
                                                  'КОСМЕТИКИ BERNOVICH ЯВЛЯЕТСЯ ',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryOld,
                                              ),
                                            ),
                                            TextSpan(
                                              text: 'МОЙ ФАМИЛЬНЫЙ ГЕРБ. ',
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: '250 ЛЕТ НАЗАД МОЙ ПРЕДОК ',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryOld,
                                              ),
                                            ),
                                            TextSpan(
                                              text:
                                                  'МИХАИЛ БЕРНОВИЧ ОСНОВАЛ ПОД СЛУЦКОМ СУКОННУЮ МАНУФАКТУРУ, ',
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text: 'ПРОДУКЦИЯ КОТОРОЙ СТАЛА ',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryOld,
                                              ),
                                            ),
                                            TextSpan(
                                              text: 'БРЕНДОМ ',
                                              style: TextStyle(),
                                            ),
                                            TextSpan(
                                              text:
                                                  'СВОЕГО ВРЕМЕНИ. С ТЕХ ПОР ФАМИЛИЯ БЕРНОВИЧ ',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryOld,
                                              ),
                                            ),
                                            TextSpan(
                                              text:
                                                  '— СИМВОЛ ТОЧНОСТИ И БЕЗУПРЕЧНОГО КАЧЕСТВА.',
                                              style: TextStyle(),
                                            )
                                          ],
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMediumFamily,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMediumIsCustom,
                                              ),
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ].divide(SizedBox(height: 20.0)),
                                  ),
                                ),
                              ),
                              FutureBuilder<List<CategoriesRow>>(
                                future: CategoriesTable().querySingleRow(
                                  queryFn: (q) => q.eqOrNull(
                                    'id',
                                    6,
                                  ),
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 10.0,
                                        height: 10.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            Color(0x00F9CAC6),
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  List<CategoriesRow> saleCategoriesRowList =
                                      snapshot.data!;

                                  final saleCategoriesRow =
                                      saleCategoriesRowList.isNotEmpty
                                          ? saleCategoriesRowList.first
                                          : null;

                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      context
                                          .pushNamed(ListSaleWidget.routeName);
                                    },
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 399.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 340.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          1.0),
                                                ),
                                                child: Visibility(
                                                  visible: saleCategoriesRow
                                                              ?.image !=
                                                          null &&
                                                      saleCategoriesRow
                                                              ?.image !=
                                                          '',
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            1.0),
                                                    child: Image.network(
                                                      saleCategoriesRow!.image!,
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          3.2,
                                                      height: 340.0,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 20.0, 0.0, 4.0),
                                                child: Text(
                                                  (saleCategoriesRow.name!)
                                                      .toUpperCase(),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMediumFamily,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .accent1,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMediumIsCustom,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 650.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).secondary,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 55.0, 20.0, 30.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        'ИСКРЯЩИЕСЯ \nИ НЕЖНЫЕ\nЦВЕТА',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          fontSize: 32.0,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        '     С ЭФФЕКТОМ ВЛАЖНОЙ \n                         КОЖИ И СВЕРКАЮЩИХ ГЛАЗ',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                                  )
                                                ],
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMediumFamily,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryBackground,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMediumIsCustom,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 45.0),
                                      child: Container(
                                        width: double.infinity,
                                        height: 200.0,
                                        child: CarouselSlider(
                                          items: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(1.0),
                                              child: Image.asset(
                                                'assets/images/DSCF9326_resized.jpg',
                                                width: 104.0,
                                                height: 146.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(1.0),
                                              child: Image.asset(
                                                'assets/images/IMG_4774.JPG',
                                                width: 104.0,
                                                height: 146.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(1.0),
                                              child: Image.asset(
                                                'assets/images/IMG_3189-web.jpg',
                                                width: 104.0,
                                                height: 146.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(1.0),
                                              child: Image.asset(
                                                'assets/images/621617536_18060794906656497_6330717514631432739_n.jpg',
                                                width: 104.0,
                                                height: 146.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                          carouselController:
                                              _model.carouselController ??=
                                                  CarouselSliderController(),
                                          options: CarouselOptions(
                                            initialPage: 1,
                                            viewportFraction: 0.5,
                                            disableCenter: true,
                                            enlargeCenterPage: true,
                                            enlargeFactor: 0.25,
                                            enableInfiniteScroll: true,
                                            scrollDirection: Axis.horizontal,
                                            autoPlay: true,
                                            autoPlayAnimationDuration:
                                                Duration(milliseconds: 800),
                                            autoPlayInterval: Duration(
                                                milliseconds: (800 + 4000)),
                                            autoPlayCurve: Curves.linear,
                                            pauseAutoPlayInFiniteScroll: true,
                                            onPageChanged: (index, _) => _model
                                                .carouselCurrentIndex = index,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 20.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                context.pushNamed(
                                                    CategoriesWidget.routeName);
                                              },
                                              text: 'ПЕРЕЙТИ В КАТАЛОГ',
                                              options: FFButtonOptions(
                                                height: 48.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmallFamily,
                                                          color: Colors.white,
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmallIsCustom,
                                                        ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(1.0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 46.0, 0.0, 20.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 49.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondary,
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: Image.asset(
                                              'assets/images/bernovich_rosegold_1.png',
                                            ).image,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ].divide(SizedBox(height: 74.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if ((isWeb
                        ? MediaQuery.viewInsetsOf(context).bottom > 0
                        : _isKeyboardVisible) ==
                    false)
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        wrapWithModel(
                          model: _model.navBarModel,
                          updateCallback: () => safeSetState(() {}),
                          child: NavBarWidget(
                            index: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
