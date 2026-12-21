import '/auth/firebase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/category_component/category_component_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/success/suc_element/suc_element_widget.dart';
import '/warning/warn_element_button/warn_element_button_widget.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'home_model.dart';
import '/shared/index.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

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
          body: Stack(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.92,
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FutureBuilder<List<BannersRow>>(
                            future: AppQueryCache.instance.getOrFetch('banners_ordered', () => BannersTable().queryRows(
                              queryFn: (q) => q.order('id', ascending: true),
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
                              List<BannersRow> bannersListBannersRowList =
                                  snapshot.data!;

                              return Container(
                                height:
                                    MediaQuery.sizeOf(context).height * 0.927,
                                decoration: BoxDecoration(),
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  child: FutureBuilder<
                                      List<
                                          SubcategoriesWithActiveProductCountRow>>(
                                    future:
                                        SubcategoriesWithActiveProductCountTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'is_active',
                                            true,
                                          )
                                          .order('id', ascending: true),
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (snapshot.hasError) {
                                        return const AppErrorView();
                                      }
                                      if (snapshot.hasError) {
                                        return const AppErrorView();
                                      }
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0xFFCD8882),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<SubcategoriesWithActiveProductCountRow>
                                          categoriesListSubcategoriesWithActiveProductCountRowList =
                                          snapshot.data!;

                                      return Container(
                                        decoration: BoxDecoration(),
                                        child: SingleChildScrollView(
                                          primary: false,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 130.0, 0.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  decoration: BoxDecoration(),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(20.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Builder(
                                                      builder: (context) {
                                                        final eyes =
                                                            categoriesListSubcategoriesWithActiveProductCountRowList
                                                                .where((e) =>
                                                                    e.category ==
                                                                    1)
                                                                .toList();

                                                        return SingleChildScrollView(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: List.generate(
                                                                    eyes.length,
                                                                    (eyesIndex) {
                                                              final eyesItem =
                                                                  eyes[
                                                                      eyesIndex];
                                                              return InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  context
                                                                      .pushNamed(
                                                                    ListProductsWidget
                                                                        .routeName,
                                                                    queryParameters:
                                                                        {
                                                                      'subcategoryID':
                                                                          serializeParam(
                                                                        eyesItem
                                                                            .id,
                                                                        ParamType
                                                                            .int,
                                                                      ),
                                                                      'subName':
                                                                          serializeParam(
                                                                        eyesItem
                                                                            .name,
                                                                        ParamType
                                                                            .String,
                                                                      ),
                                                                      'categoryName':
                                                                          serializeParam(
                                                                        eyesItem
                                                                            .categoryName,
                                                                        ParamType
                                                                            .String,
                                                                      ),
                                                                    }.withoutNulls,
                                                                  );
                                                                },
                                                                child:
                                                                    CategoryComponentWidget(
                                                                  key: Key(
                                                                      'Key1j1_${eyesIndex}_of_${eyes.length}'),
                                                                  subcategoryRow:
                                                                      eyesItem,
                                                                ),
                                                              );
                                                            })
                                                                .divide(SizedBox(
                                                                    width:
                                                                        10.0))
                                                                .addToEnd(SizedBox(
                                                                    width:
                                                                        20.0)),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                decoration: BoxDecoration(),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 0.0, 0.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final face =
                                                          categoriesListSubcategoriesWithActiveProductCountRowList
                                                              .where((e) =>
                                                                  e.category ==
                                                                  2)
                                                              .toList();

                                                      return SingleChildScrollView(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: List.generate(
                                                                  face.length,
                                                                  (faceIndex) {
                                                            final faceItem =
                                                                face[faceIndex];
                                                            return InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                context
                                                                    .pushNamed(
                                                                  ListProductsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'subcategoryID':
                                                                        serializeParam(
                                                                      faceItem
                                                                          .id,
                                                                      ParamType
                                                                          .int,
                                                                    ),
                                                                    'subName':
                                                                        serializeParam(
                                                                      faceItem
                                                                          .name,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                    'categoryName':
                                                                        serializeParam(
                                                                      faceItem
                                                                          .categoryName,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              child:
                                                                  CategoryComponentWidget(
                                                                key: Key(
                                                                    'Keyxaf_${faceIndex}_of_${face.length}'),
                                                                subcategoryRow:
                                                                    faceItem,
                                                              ),
                                                            );
                                                          })
                                                              .divide(SizedBox(
                                                                  width: 10.0))
                                                              .addToEnd(SizedBox(
                                                                  width: 20.0)),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 200.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              1.0),
                                                      child: CachedNetworkImage(
                                                        fadeInDuration:
                                                            Duration(
                                                                milliseconds:
                                                                    100),
                                                        fadeOutDuration:
                                                            Duration(
                                                                milliseconds:
                                                                    100),
                                                        imageUrl:
                                                            bannersListBannersRowList
                                                                .elementAtOrNull(
                                                                    0)!
                                                                .image!,
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 200.0,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 10.0)),
                                                ),
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                decoration: BoxDecoration(),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 0.0, 0.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final lips =
                                                          categoriesListSubcategoriesWithActiveProductCountRowList
                                                              .where((e) =>
                                                                  e.category ==
                                                                  3)
                                                              .toList();

                                                      return SingleChildScrollView(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: List.generate(
                                                                  lips.length,
                                                                  (lipsIndex) {
                                                            final lipsItem =
                                                                lips[lipsIndex];
                                                            return InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                context
                                                                    .pushNamed(
                                                                  ListProductsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'subcategoryID':
                                                                        serializeParam(
                                                                      lipsItem
                                                                          .id,
                                                                      ParamType
                                                                          .int,
                                                                    ),
                                                                    'subName':
                                                                        serializeParam(
                                                                      lipsItem
                                                                          .name,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                    'categoryName':
                                                                        serializeParam(
                                                                      lipsItem
                                                                          .categoryName,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              child:
                                                                  CategoryComponentWidget(
                                                                key: Key(
                                                                    'Keyodl_${lipsIndex}_of_${lips.length}'),
                                                                subcategoryRow:
                                                                    lipsItem,
                                                              ),
                                                            );
                                                          })
                                                              .divide(SizedBox(
                                                                  width: 10.0))
                                                              .addToEnd(SizedBox(
                                                                  width: 20.0)),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                decoration: BoxDecoration(),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          20.0, 0.0, 0.0, 0.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final accessories =
                                                          categoriesListSubcategoriesWithActiveProductCountRowList
                                                              .where((e) =>
                                                                  e.category ==
                                                                  4)
                                                              .toList();

                                                      return SingleChildScrollView(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: List.generate(
                                                                  accessories
                                                                      .length,
                                                                  (accessoriesIndex) {
                                                            final accessoriesItem =
                                                                accessories[
                                                                    accessoriesIndex];
                                                            return InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                context
                                                                    .pushNamed(
                                                                  ListProductsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'subcategoryID':
                                                                        serializeParam(
                                                                      accessoriesItem
                                                                          .id,
                                                                      ParamType
                                                                          .int,
                                                                    ),
                                                                    'subName':
                                                                        serializeParam(
                                                                      accessoriesItem
                                                                          .name,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                    'categoryName':
                                                                        serializeParam(
                                                                      accessoriesItem
                                                                          .categoryName,
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              child:
                                                                  CategoryComponentWidget(
                                                                key: Key(
                                                                    'Key3n8_${accessoriesIndex}_of_${accessories.length}'),
                                                                subcategoryRow:
                                                                    accessoriesItem,
                                                              ),
                                                            );
                                                          })
                                                              .divide(SizedBox(
                                                                  width: 10.0))
                                                              .addToEnd(SizedBox(
                                                                  width: 20.0)),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 200.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              1.0),
                                                      child: CachedNetworkImage(
                                                        fadeInDuration:
                                                            Duration(
                                                                milliseconds:
                                                                    100),
                                                        fadeOutDuration:
                                                            Duration(
                                                                milliseconds:
                                                                    100),
                                                        imageUrl:
                                                            bannersListBannersRowList
                                                                .elementAtOrNull(
                                                                    1)!
                                                                .image!,
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 200.0,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 10.0)),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                  ),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        decoration:
                                                            BoxDecoration(),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      1.0),
                                                          child: Image.asset(
                                                            'assets/images/Logo_Bernovich_GothamFont.png',
                                                            width: 200.0,
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      ),
                                                      RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: 'СИМВОЛОМ ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  'КОСМЕТИКИ BERNOVICH ЯВЛЯЕТСЯ ',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryOld,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  'МОЙ ФАМИЛЬНЫЙ ГЕРБ. ',
                                                              style:
                                                                  TextStyle(),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  '250 ЛЕТ НАЗАД МОЙ ПРЕДОК ',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryOld,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  'МИХАЛ БЕРНОВИЧ ОСНОВАЛ ПОД СЛУЦКОМ СУКОННУЮ МАНУФАКТУРУ, ',
                                                              style:
                                                                  TextStyle(),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  'ПРОДУКЦИЯ КОТОРОЙ СТАЛА ',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryOld,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: 'БРЕНДОМ ',
                                                              style:
                                                                  TextStyle(),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  'СВОЕГО ВРЕМЕНИ. С ТЕХ ПОР ФАМИЛИЯ БЕРНОВИЧ ',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryOld,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  '— СИМВОЛ ТОЧНОСТИ И БЕЗУПРЕЧНОГО КАЧЕСТВА.',
                                                              style:
                                                                  TextStyle(),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                        textAlign:
                                                            TextAlign.justify,
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 20.0)),
                                                  ),
                                                ),
                                              ),
                                              FutureBuilder<
                                                  List<CategoriesRow>>(
                                                future: CategoriesTable()
                                                    .querySingleRow(
                                                  queryFn: (q) => q.eqOrNull(
                                                    'id',
                                                    6,
                                                  ),
                                                ),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (snapshot.hasError) {
                                                    return const AppErrorView();
                                                  }
                                                  if (snapshot.hasError) {
                                                    return const AppErrorView();
                                                  }
                                                  if (!snapshot.hasData) {
                                                    return Center(
                                                      child: SizedBox(
                                                        width: 10.0,
                                                        height: 10.0,
                                                        child:
                                                            CircularProgressIndicator(
                                                          valueColor:
                                                              AlwaysStoppedAnimation<
                                                                  Color>(
                                                            Color(0xFFCD8882),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                  List<CategoriesRow>
                                                      saleCategoriesRowList =
                                                      snapshot.data!;

                                                  final saleCategoriesRow =
                                                      saleCategoriesRowList
                                                              .isNotEmpty
                                                          ? saleCategoriesRowList
                                                              .first
                                                          : null;

                                                  return InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          ListSaleWidget
                                                              .routeName);
                                                    },
                                                    child: Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  1.0,
                                                          height: 399.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryBackground,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .end,
                                                            children: [
                                                              Container(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    1.0,
                                                                height: 340.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              1.0),
                                                                ),
                                                                child:
                                                                    Visibility(
                                                                  visible: saleCategoriesRow
                                                                              ?.image !=
                                                                          null &&
                                                                      saleCategoriesRow
                                                                              ?.image !=
                                                                          '',
                                                                  child:
                                                                      ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            1.0),
                                                                    child: Image
                                                                        .network(
                                                                      saleCategoriesRow!
                                                                          .image!,
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          3.2,
                                                                      height:
                                                                          340.0,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            20.0,
                                                                            0.0,
                                                                            4.0),
                                                                child: Text(
                                                                  (saleCategoriesRow
                                                                          .name!)
                                                                      .toUpperCase(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .accent1,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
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
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: isiOS ? 800.0 : 700.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondary,
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  55.0,
                                                                  20.0,
                                                                  30.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Expanded(
                                                            child: RichText(
                                                              textScaler:
                                                                  MediaQuery.of(
                                                                          context)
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
                                                                              FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryBackground,
                                                                          fontSize:
                                                                              32.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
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
                                                                              FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryBackground,
                                                                          fontSize:
                                                                              12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          useGoogleFonts:
                                                                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                        ),
                                                                  )
                                                                ],
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          FlutterFlowTheme.of(context)
                                                                              .bodyMediumFamily,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryBackground,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      useGoogleFonts:
                                                                          !FlutterFlowTheme.of(context)
                                                                              .bodyMediumIsCustom,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  45.0),
                                                      child: Container(
                                                        width: double.infinity,
                                                        height: 200.0,
                                                        child: CarouselSlider(
                                                          items: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/DSCF9326_resized.jpg',
                                                                width: 104.0,
                                                                height: 146.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/IMG_4774.JPG',
                                                                width: 104.0,
                                                                height: 146.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/IMG_3189-web.jpg',
                                                                width: 104.0,
                                                                height: 146.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          1.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/621617536_18060794906656497_6330717514631432739_n.jpg',
                                                                width: 104.0,
                                                                height: 146.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                          carouselController: _model
                                                                  .carouselController ??=
                                                              CarouselSliderController(),
                                                          options:
                                                              CarouselOptions(
                                                            initialPage: 1,
                                                            viewportFraction:
                                                                0.5,
                                                            disableCenter: true,
                                                            enlargeCenterPage:
                                                                true,
                                                            enlargeFactor: 0.25,
                                                            enableInfiniteScroll:
                                                                true,
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            autoPlay: true,
                                                            autoPlayAnimationDuration:
                                                                Duration(
                                                                    milliseconds:
                                                                        800),
                                                            autoPlayInterval:
                                                                Duration(
                                                                    milliseconds:
                                                                        (800 +
                                                                            4000)),
                                                            autoPlayCurve:
                                                                Curves.linear,
                                                            pauseAutoPlayInFiniteScroll:
                                                                true,
                                                            onPageChanged: (index,
                                                                    _) =>
                                                                _model.carouselCurrentIndex =
                                                                    index,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                FFButtonWidget(
                                                              onPressed:
                                                                  () async {
                                                                context.pushNamed(
                                                                    CategoriesWidget
                                                                        .routeName);
                                                              },
                                                              text:
                                                                  'ПЕРЕЙТИ В КАТАЛОГ',
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 48.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      fontFamily:
                                                                          FlutterFlowTheme.of(context)
                                                                              .titleSmallFamily,
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          14.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      useGoogleFonts:
                                                                          !FlutterFlowTheme.of(context)
                                                                              .titleSmallIsCustom,
                                                                    ),
                                                                elevation: 0.0,
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryBackground,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            1.0),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  46.0,
                                                                  0.0,
                                                                  20.0),
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 49.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary,
                                                          image:
                                                              DecorationImage(
                                                            fit: BoxFit.contain,
                                                            image: Image.asset(
                                                              'assets/images/bernovich_rosegold_1_(1).png',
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
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.075,
                      decoration: BoxDecoration(),
                      child: wrapWithModel(
                        model: _model.navBarModel,
                        updateCallback: () => safeSetState(() {}),
                        child: NavBarWidget(
                          index: 1,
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 80.0, 0.0, 0.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(1.0),
                            child: Image.asset(
                              'assets/images/logo_text.png',
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 30.0,
                              fit: BoxFit.contain,
                              alignment: Alignment(0.0, -1.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
