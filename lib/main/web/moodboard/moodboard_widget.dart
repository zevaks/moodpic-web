import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'moodboard_model.dart';
export 'moodboard_model.dart';

class MoodboardWidget extends StatefulWidget {
  const MoodboardWidget({
    super.key,
    required this.moodboardId,
  });

  final String? moodboardId;

  static String routeName = 'Moodboard';
  static String routePath = '/moodboard/:moodboardId';

  @override
  State<MoodboardWidget> createState() => _MoodboardWidgetState();
}

class _MoodboardWidgetState extends State<MoodboardWidget>
    with TickerProviderStateMixin {
  late MoodboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MoodboardModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // Get moodboard
      _model.getMoodbaord = await PublicMoodboardsViewTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'moodboard_id',
          widget.moodboardId,
        ),
      );
      // FinishLoading
      _model.isPageLoading = false;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'iconOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Title(
        title: 'Moodboard',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: PopScope(
            canPop: false,
            child: Scaffold(
              key: scaffoldKey,
              backgroundColor: colorFromCssString(
                _model.getMoodbaord!.firstOrNull!.mdbBkgColor!,
                defaultColor: Colors.white,
              ),
              body: SafeArea(
                top: true,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      if (_model.isPageLoading) {
                        return Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(
                            color: Colors.white,
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.loop,
                                  color: FlutterFlowTheme.of(context).main,
                                  size: 36.0,
                                ).animateOnPageLoad(
                                    animationsMap['iconOnPageLoadAnimation']!),
                              ],
                            ),
                          ),
                        );
                      } else {
                        return Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: MediaQuery.sizeOf(context).height * 1.0,
                          decoration: BoxDecoration(
                            color: colorFromCssString(
                              valueOrDefault<String>(
                                _model.getMoodbaord?.firstOrNull?.mdbBkgColor,
                                '#FFFFFF',
                              ),
                              defaultColor: FlutterFlowTheme.of(context).white,
                            ),
                          ),
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Container(
                            width: valueOrDefault<double>(
                              () {
                                if (MediaQuery.sizeOf(context).width > 1280.0) {
                                  return 950.0;
                                } else if (MediaQuery.sizeOf(context).width >
                                    768.0) {
                                  return (MediaQuery.sizeOf(context).width *
                                      0.8);
                                } else {
                                  return MediaQuery.sizeOf(context).width;
                                }
                              }(),
                              950.0,
                            ),
                            decoration: BoxDecoration(
                              color: colorFromCssString(
                                valueOrDefault<String>(
                                  _model.getMoodbaord?.firstOrNull?.mdbBkgColor,
                                  '#FFFFFF',
                                ),
                                defaultColor:
                                    FlutterFlowTheme.of(context).white,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width < 768.0
                                        ? FFAppConstants.LeftPadding.toDouble()
                                        : 0.0,
                                    0.0,
                                  ),
                                  0.0,
                                  valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width < 768.0
                                        ? FFAppConstants.RightPadding.toDouble()
                                        : 0.0,
                                    0.0,
                                  ),
                                  0.0),
                              child: SingleChildScrollView(
                                primary: false,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              valueOrDefault<String>(
                                                _model.getMoodbaord?.firstOrNull
                                                    ?.mdbTitle,
                                                'empty',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .displayMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .displayMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                768.0
                                                            ? 36.0
                                                            : 24.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .displayMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Divider(
                                      thickness: 0.5,
                                      color: FlutterFlowTheme.of(context).grey4,
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Text(
                                          valueOrDefault<String>(
                                            () {
                                              if (_model
                                                      .getMoodbaord
                                                      ?.firstOrNull
                                                      ?.mdbLanguage ==
                                                  MdbLanguage.English.name) {
                                                return 'General information';
                                              } else if (_model
                                                      .getMoodbaord
                                                      ?.firstOrNull
                                                      ?.mdbLanguage ==
                                                  MdbLanguage.Russian.name) {
                                                return 'Общая информация';
                                              } else if (_model
                                                      .getMoodbaord
                                                      ?.firstOrNull
                                                      ?.mdbLanguage ==
                                                  MdbLanguage.Ukrainian.name) {
                                                return 'Загальна інформація';
                                              } else if (_model
                                                      .getMoodbaord
                                                      ?.firstOrNull
                                                      ?.mdbLanguage ==
                                                  MdbLanguage.Cestina.name) {
                                                return 'Obecné informace';
                                              } else {
                                                return 'General information';
                                              }
                                            }(),
                                            'General information',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontStyle,
                                                ),
                                                fontSize:
                                                    MediaQuery.sizeOf(context)
                                                                .width >
                                                            768.0
                                                        ? 24.0
                                                        : 18.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleLarge
                                                        .fontStyle,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Flex(
                                      direction:
                                          (MediaQuery.sizeOf(context).width >
                                                      768.0
                                                  ? true
                                                  : false)
                                              ? Axis.horizontal
                                              : Axis.vertical,
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width: 400.0,
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .calendar_month_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .grey3,
                                                    size: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            768.0
                                                        ? 22.0
                                                        : 20.0,
                                                  ),
                                                  Text(
                                                    valueOrDefault<String>(
                                                      () {
                                                        if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .English.name) {
                                                          return 'Date and time';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Russian.name) {
                                                          return 'Дата и время';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Ukrainian
                                                                .name) {
                                                          return 'Дата і час';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Cestina.name) {
                                                          return 'Datum a čas';
                                                        } else {
                                                          return 'Date and time';
                                                        }
                                                      }(),
                                                      'Date and time',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? 18.0
                                                              : 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .calendar_month_outlined,
                                                    color: Color(0x0014171B),
                                                    size: 24.0,
                                                  ),
                                                  Text(
                                                    valueOrDefault<String>(
                                                      _model
                                                          .getMoodbaord
                                                          ?.firstOrNull
                                                          ?.mdbDateShoot,
                                                      '01.01.2000, 00:00',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF5F6368),
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? 18.0
                                                              : 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ].divide(SizedBox(height: 5.0)),
                                          ),
                                        ),
                                        Container(
                                          width: 400.0,
                                          decoration: BoxDecoration(),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Transform.scale(
                                                    scaleX: -1.0,
                                                    scaleY: 1.0,
                                                    child: Icon(
                                                      Icons.payments_outlined,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .grey3,
                                                      size: MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >
                                                              768.0
                                                          ? 22.0
                                                          : 20.0,
                                                    ),
                                                  ),
                                                  Text(
                                                    valueOrDefault<String>(
                                                      () {
                                                        if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .English.name) {
                                                          return 'Price';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Russian.name) {
                                                          return 'Цена';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Ukrainian
                                                                .name) {
                                                          return 'Ціна';
                                                        } else if (_model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbLanguage ==
                                                            MdbLanguage
                                                                .Cestina.name) {
                                                          return 'Cena';
                                                        } else {
                                                          return 'Price';
                                                        }
                                                      }(),
                                                      'Price',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? 18.0
                                                              : 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Icon(
                                                    Icons
                                                        .calendar_month_outlined,
                                                    color: Color(0x0014171B),
                                                    size: 24.0,
                                                  ),
                                                  Text(
                                                    valueOrDefault<String>(
                                                      _model
                                                          .getMoodbaord
                                                          ?.firstOrNull
                                                          ?.mdbPrice,
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF5F6368),
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? 18.0
                                                              : 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ].divide(SizedBox(height: 5.0)),
                                          ),
                                        ),
                                      ].divide(
                                          (MediaQuery.sizeOf(context).width >
                                                      768.0
                                                  ? true
                                                  : false)
                                              ? SizedBox(width: 10.0)
                                              : SizedBox(height: 10.0)),
                                    ),
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Flexible(
                                            child: Container(
                                              decoration: BoxDecoration(),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .mode_edit_outlined,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .grey3,
                                                        size: MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                768.0
                                                            ? 22.0
                                                            : 20.0,
                                                      ),
                                                      Text(
                                                        valueOrDefault<String>(
                                                          () {
                                                            if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .English
                                                                    .name) {
                                                              return 'Description';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Russian
                                                                    .name) {
                                                              return 'Описание';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Ukrainian
                                                                    .name) {
                                                              return 'Опис';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Cestina
                                                                    .name) {
                                                              return 'Popis';
                                                            } else {
                                                              return 'Description';
                                                            }
                                                          }(),
                                                          'Description',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width >
                                                                              768.0
                                                                          ? 18.0
                                                                          : 16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 8.0)),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .calendar_month_outlined,
                                                        color:
                                                            Color(0x0014171B),
                                                        size: 24.0,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            _model
                                                                .getMoodbaord
                                                                ?.firstOrNull
                                                                ?.mdbDescription,
                                                            '. . .',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF5F6368),
                                                                fontSize:
                                                                    MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 18.0
                                                                        : 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 8.0)),
                                                  ),
                                                ].divide(SizedBox(height: 5.0)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if ((_model.getMoodbaord?.firstOrNull
                                                    ?.mdbPolicy !=
                                                null &&
                                            _model.getMoodbaord?.firstOrNull
                                                    ?.mdbPolicy !=
                                                '') ||
                                        (_model.getMoodbaord?.firstOrNull
                                                    ?.mdbTerms !=
                                                null &&
                                            _model.getMoodbaord?.firstOrNull
                                                    ?.mdbTerms !=
                                                ''))
                                      Divider(
                                        thickness: 0.5,
                                        color:
                                            FlutterFlowTheme.of(context).grey4,
                                      ),
                                    Flex(
                                      direction:
                                          (MediaQuery.sizeOf(context).width >
                                                      768.0
                                                  ? true
                                                  : false)
                                              ? Axis.horizontal
                                              : Axis.vertical,
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Visibility(
                                          visible: _model
                                                      .getMoodbaord
                                                      ?.firstOrNull
                                                      ?.mdbPolicy !=
                                                  null &&
                                              _model.getMoodbaord?.firstOrNull
                                                      ?.mdbPolicy !=
                                                  '',
                                          child: Container(
                                            width: 400.0,
                                            decoration: BoxDecoration(),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .privacy_tip_outlined,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .grey3,
                                                      size: MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >
                                                              768.0
                                                          ? 22.0
                                                          : 20.0,
                                                    ),
                                                    Text(
                                                      valueOrDefault<String>(
                                                        () {
                                                          if (_model
                                                                  .getMoodbaord
                                                                  ?.firstOrNull
                                                                  ?.mdbLanguage ==
                                                              MdbLanguage
                                                                  .English
                                                                  .name) {
                                                            return 'Privacy and policy';
                                                          } else if (_model
                                                                  .getMoodbaord
                                                                  ?.firstOrNull
                                                                  ?.mdbLanguage ==
                                                              MdbLanguage
                                                                  .Russian
                                                                  .name) {
                                                            return 'Политика конфиденциальности';
                                                          } else if (_model
                                                                  .getMoodbaord
                                                                  ?.firstOrNull
                                                                  ?.mdbLanguage ==
                                                              MdbLanguage
                                                                  .Ukrainian
                                                                  .name) {
                                                            return 'Політика конфіденційності';
                                                          } else if (_model
                                                                  .getMoodbaord
                                                                  ?.firstOrNull
                                                                  ?.mdbLanguage ==
                                                              MdbLanguage
                                                                  .Cestina
                                                                  .name) {
                                                            return 'Zásady ochrany osobních údajů';
                                                          } else {
                                                            return 'Privacy and policy';
                                                          }
                                                        }(),
                                                        'Privacy and policy',
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize:
                                                                    MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 18.0
                                                                        : 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .calendar_month_outlined,
                                                      color: Color(0x0014171B),
                                                      size: 24.0,
                                                    ),
                                                    Flexible(
                                                      child: InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          // Opne Privacy
                                                          await launchURL(_model
                                                              .getMoodbaord!
                                                              .firstOrNull!
                                                              .mdbPolicy!);
                                                        },
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            () {
                                                              if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .English
                                                                      .name) {
                                                                return 'Link to privacy and policy';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Russian
                                                                      .name) {
                                                                return 'Ссылка на политику конфиденциальности ';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Ukrainian
                                                                      .name) {
                                                                return 'Посилання на політику конфіденційності';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Cestina
                                                                      .name) {
                                                                return 'Odkaz na zásady ochrany osobních údajů';
                                                              } else {
                                                                return 'Link to privacy and policy';
                                                              }
                                                            }(),
                                                            'Link to privacy and policy',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .grey2,
                                                                fontSize:
                                                                    MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 18.0
                                                                        : 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                                decoration:
                                                                    TextDecoration
                                                                        .underline,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ].divide(SizedBox(height: 5.0)),
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: _model.getMoodbaord
                                                      ?.firstOrNull?.mdbTerms !=
                                                  null &&
                                              _model.getMoodbaord?.firstOrNull
                                                      ?.mdbTerms !=
                                                  '',
                                          child: Flexible(
                                            child: Container(
                                              width: 400.0,
                                              decoration: BoxDecoration(),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Icon(
                                                        Icons.shield_outlined,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .grey3,
                                                        size: MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                768.0
                                                            ? 22.0
                                                            : 20.0,
                                                      ),
                                                      Text(
                                                        valueOrDefault<String>(
                                                          () {
                                                            if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .English
                                                                    .name) {
                                                              return 'Terms and conditions';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Russian
                                                                    .name) {
                                                              return 'Условия использования';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Ukrainian
                                                                    .name) {
                                                              return 'Умови використання';
                                                            } else if (_model
                                                                    .getMoodbaord
                                                                    ?.firstOrNull
                                                                    ?.mdbLanguage ==
                                                                MdbLanguage
                                                                    .Cestina
                                                                    .name) {
                                                              return 'Podmínky používání';
                                                            } else {
                                                              return 'Terms and conditions';
                                                            }
                                                          }(),
                                                          'Terms and conditions',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width >
                                                                              768.0
                                                                          ? 18.0
                                                                          : 16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 8.0)),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .calendar_month_outlined,
                                                        color:
                                                            Color(0x0014171B),
                                                        size: 24.0,
                                                      ),
                                                      Flexible(
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            // Opne Privacy
                                                            await launchURL(_model
                                                                .getMoodbaord!
                                                                .firstOrNull!
                                                                .mdbTerms!);
                                                          },
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              () {
                                                                if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .English
                                                                        .name) {
                                                                  return 'Link to terms and conditions';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Russian
                                                                        .name) {
                                                                  return 'Ссылка на условия использования';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Ukrainian
                                                                        .name) {
                                                                  return 'Посилання на умови використання';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Cestina
                                                                        .name) {
                                                                  return 'Odkaz na obchodní podmínky';
                                                                } else {
                                                                  return 'Link to terms and conditions';
                                                                }
                                                              }(),
                                                              'Link to terms and conditions',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .grey2,
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width >
                                                                              768.0
                                                                          ? 18.0
                                                                          : 16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .underline,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 8.0)),
                                                  ),
                                                ].divide(SizedBox(height: 5.0)),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(
                                          (MediaQuery.sizeOf(context).width >
                                                      768.0
                                                  ? true
                                                  : false)
                                              ? SizedBox(width: 8.0)
                                              : SizedBox(height: 8.0)),
                                    ),
                                    if ((_model.getMoodbaord?.firstOrNull
                                                    ?.mdbPolicy !=
                                                null &&
                                            _model.getMoodbaord?.firstOrNull
                                                    ?.mdbPolicy !=
                                                '') ||
                                        (_model.getMoodbaord?.firstOrNull
                                                    ?.mdbTerms !=
                                                null &&
                                            _model.getMoodbaord?.firstOrNull
                                                    ?.mdbTerms !=
                                                ''))
                                      Flexible(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Flexible(
                                              child: Container(
                                                decoration: BoxDecoration(),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        Icon(
                                                          Icons
                                                              .warning_amber_outlined,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey3,
                                                          size: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? 22.0
                                                              : 20.0,
                                                        ),
                                                        Text(
                                                          valueOrDefault<
                                                              String>(
                                                            () {
                                                              if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .English
                                                                      .name) {
                                                                return 'User agreement';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Russian
                                                                      .name) {
                                                                return 'Пользовательское соглашение';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Ukrainian
                                                                      .name) {
                                                                return 'Угода користувача';
                                                              } else if (_model
                                                                      .getMoodbaord
                                                                      ?.firstOrNull
                                                                      ?.mdbLanguage ==
                                                                  MdbLanguage
                                                                      .Cestina
                                                                      .name) {
                                                                return 'Uživatelská smlouva';
                                                              } else {
                                                                return 'User agreement';
                                                              }
                                                            }(),
                                                            'User agreement',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize:
                                                                    MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 18.0
                                                                        : 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 8.0)),
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Icon(
                                                          Icons
                                                              .calendar_month_outlined,
                                                          color:
                                                              Color(0x0014171B),
                                                          size: 24.0,
                                                        ),
                                                        Flexible(
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              () {
                                                                if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .English
                                                                        .name) {
                                                                  return 'By purchasing this session, I agree with the provided privacy policy and terms and conditions.';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Russian
                                                                        .name) {
                                                                  return 'Приобретая эту съемку, я соглашаюсь с предоставленными политикой конфиденциальности и условиями использования.';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Ukrainian
                                                                        .name) {
                                                                  return 'Купуючи цю зйомку, я погоджуюся з наданими політикою конфіденційності та умовами використання.';
                                                                } else if (_model
                                                                        .getMoodbaord
                                                                        ?.firstOrNull
                                                                        ?.mdbLanguage ==
                                                                    MdbLanguage
                                                                        .Cestina
                                                                        .name) {
                                                                  return 'Zakoupením této relace souhlasím s poskytnutými zásadami ochrany osobních údajů a obchodními podmínkami.';
                                                                } else {
                                                                  return 'By purchasing this session, I agree with the provided privacy policy and terms and conditions.';
                                                                }
                                                              }(),
                                                              'By purchasing this session, I agree with the provided privacy policy and terms and conditions.',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF5F6368),
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width >
                                                                              768.0
                                                                          ? 18.0
                                                                          : 16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 8.0)),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 5.0)),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    Divider(
                                      thickness: 0.5,
                                      color: FlutterFlowTheme.of(context).grey4,
                                    ),
                                    Expanded(
                                      child: Container(
                                        decoration: BoxDecoration(),
                                        child: Builder(
                                          builder: (context) {
                                            final section = getJsonField(
                                              _model.getMoodbaord?.firstOrNull
                                                  ?.sections,
                                              r'''$''',
                                            ).toList();

                                            return Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children:
                                                  List.generate(section.length,
                                                      (sectionIndex) {
                                                final sectionItem =
                                                    section[sectionIndex];
                                                return Container(
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      if (valueOrDefault<bool>(
                                                            getJsonField(
                                                                  sectionItem,
                                                                  r'''$.details.images[0]''',
                                                                ) !=
                                                                null,
                                                            true,
                                                          ) ||
                                                          (getJsonField(
                                                                sectionItem,
                                                                r'''$.details.text''',
                                                              ) !=
                                                              null) ||
                                                          (getJsonField(
                                                                sectionItem,
                                                                r'''$.details.checklist.options[0]''',
                                                              ) !=
                                                              null) ||
                                                          (getJsonField(
                                                                sectionItem,
                                                                r'''$.details.links.links[0]''',
                                                              ) !=
                                                              null) ||
                                                          (getJsonField(
                                                                sectionItem,
                                                                r'''$.details.comments[0]''',
                                                              ) !=
                                                              null))
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                getJsonField(
                                                                  sectionItem,
                                                                  r'''$.section_title''',
                                                                )?.toString(),
                                                                'empty',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize: MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 24.0
                                                                        : 18.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                      if (valueOrDefault<bool>(
                                                        getJsonField(
                                                              sectionItem,
                                                              r'''$.details.images[0]''',
                                                            ) !=
                                                            null,
                                                        true,
                                                      ))
                                                        Builder(
                                                          builder: (context) {
                                                            final image =
                                                                getJsonField(
                                                              sectionItem,
                                                              r'''$.details.images''',
                                                            ).toList();

                                                            return MasonryGridView
                                                                .builder(
                                                              physics:
                                                                  const NeverScrollableScrollPhysics(),
                                                              gridDelegate:
                                                                  SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                                                crossAxisCount:
                                                                    () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()) {
                                                                    return 2;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletLandscapeWidth
                                                                          .toDouble()) {
                                                                    return 3;
                                                                  } else {
                                                                    return 4;
                                                                  }
                                                                }(),
                                                              ),
                                                              crossAxisSpacing:
                                                                  10.0,
                                                              mainAxisSpacing:
                                                                  10.0,
                                                              itemCount:
                                                                  image.length,
                                                              shrinkWrap: true,
                                                              itemBuilder:
                                                                  (context,
                                                                      imageIndex) {
                                                                final imageItem =
                                                                    image[
                                                                        imageIndex];
                                                                return InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    await Navigator
                                                                        .push(
                                                                      context,
                                                                      PageTransition(
                                                                        type: PageTransitionType
                                                                            .fade,
                                                                        child:
                                                                            FlutterFlowExpandedImageView(
                                                                          image:
                                                                              Image.network(
                                                                            valueOrDefault<String>(
                                                                              imageItem.toString(),
                                                                              'https://zexjdysgmdmgedbjuvsc.supabase.co/storage/v1/object/sign/tools/system/noCoverFolder.png?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJ0b29scy9zeXN0ZW0vbm9Db3ZlckZvbGRlci5wbmciLCJpYXQiOjE3NDc3NzI0NjAsImV4cCI6MTg0MjM4MDQ2MH0.JdM2xYO2Fhr21e8EgPyNB8G46OibxbHQQW5lpP3SXtg',
                                                                            ),
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            errorBuilder: (context, error, stackTrace) =>
                                                                                Image.asset(
                                                                              'assets/images/error_image.png',
                                                                              fit: BoxFit.contain,
                                                                            ),
                                                                          ),
                                                                          allowRotation:
                                                                              false,
                                                                          tag: valueOrDefault<
                                                                              String>(
                                                                            imageItem.toString(),
                                                                            'https://zexjdysgmdmgedbjuvsc.supabase.co/storage/v1/object/sign/tools/system/noCoverFolder.png?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJ0b29scy9zeXN0ZW0vbm9Db3ZlckZvbGRlci5wbmciLCJpYXQiOjE3NDc3NzI0NjAsImV4cCI6MTg0MjM4MDQ2MH0.JdM2xYO2Fhr21e8EgPyNB8G46OibxbHQQW5lpP3SXtg' +
                                                                                '$imageIndex',
                                                                          ),
                                                                          useHeroAnimation:
                                                                              true,
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                  child: Hero(
                                                                    tag: valueOrDefault<
                                                                        String>(
                                                                      imageItem
                                                                          .toString(),
                                                                      'https://zexjdysgmdmgedbjuvsc.supabase.co/storage/v1/object/sign/tools/system/noCoverFolder.png?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJ0b29scy9zeXN0ZW0vbm9Db3ZlckZvbGRlci5wbmciLCJpYXQiOjE3NDc3NzI0NjAsImV4cCI6MTg0MjM4MDQ2MH0.JdM2xYO2Fhr21e8EgPyNB8G46OibxbHQQW5lpP3SXtg' +
                                                                          '$imageIndex',
                                                                    ),
                                                                    transitionOnUserGestures:
                                                                        true,
                                                                    child:
                                                                        ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      child: Image
                                                                          .network(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          imageItem
                                                                              .toString(),
                                                                          'https://zexjdysgmdmgedbjuvsc.supabase.co/storage/v1/object/sign/tools/system/noCoverFolder.png?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJ0b29scy9zeXN0ZW0vbm9Db3ZlckZvbGRlci5wbmciLCJpYXQiOjE3NDc3NzI0NjAsImV4cCI6MTg0MjM4MDQ2MH0.JdM2xYO2Fhr21e8EgPyNB8G46OibxbHQQW5lpP3SXtg',
                                                                        ),
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        errorBuilder: (context,
                                                                                error,
                                                                                stackTrace) =>
                                                                            Image.asset(
                                                                          'assets/images/error_image.png',
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      if (getJsonField(
                                                            sectionItem,
                                                            r'''$.details.text''',
                                                          ) !=
                                                          null)
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      10.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  getJsonField(
                                                                    sectionItem,
                                                                    r'''$.details.text''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize: MediaQuery.sizeOf(context).width >
                                                                                768.0
                                                                            ? 18.0
                                                                            : 16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      if (getJsonField(
                                                        sectionItem,
                                                        r'''$.details.checklist.options[0]''',
                                                      ))
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      5.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    final checkListItem =
                                                                        getJsonField(
                                                                      sectionItem,
                                                                      r'''$.details.checklist.options''',
                                                                    ).toList();

                                                                    return Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: List.generate(
                                                                          checkListItem
                                                                              .length,
                                                                          (checkListItemIndex) {
                                                                        final checkListItemItem =
                                                                            checkListItem[checkListItemIndex];
                                                                        return Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Theme(
                                                                              data: ThemeData(
                                                                                checkboxTheme: CheckboxThemeData(
                                                                                  visualDensity: VisualDensity.compact,
                                                                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                                                  shape: RoundedRectangleBorder(
                                                                                    borderRadius: BorderRadius.only(
                                                                                      bottomLeft: Radius.circular(0.0),
                                                                                      bottomRight: Radius.circular(0.0),
                                                                                      topLeft: Radius.circular(0.0),
                                                                                      topRight: Radius.circular(0.0),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                unselectedWidgetColor: FlutterFlowTheme.of(context).main,
                                                                              ),
                                                                              child: Checkbox(
                                                                                value: _model.checkboxValueMap[checkListItemItem] ??= getJsonField(
                                                                                  checkListItemItem,
                                                                                  r'''$.isCompleted''',
                                                                                ),
                                                                                onChanged: true
                                                                                    ? null
                                                                                    : (newValue) async {
                                                                                        safeSetState(() => _model.checkboxValueMap[checkListItemItem] = newValue!);
                                                                                      },
                                                                                side: (FlutterFlowTheme.of(context).main != null)
                                                                                    ? BorderSide(
                                                                                        width: 2,
                                                                                        color: FlutterFlowTheme.of(context).main,
                                                                                      )
                                                                                    : null,
                                                                                activeColor: FlutterFlowTheme.of(context).main,
                                                                                checkColor: true ? FlutterFlowTheme.of(context).white : FlutterFlowTheme.of(context).main,
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              child: Text(
                                                                                valueOrDefault<String>(
                                                                                  getJsonField(
                                                                                    checkListItemItem,
                                                                                    r'''$.item''',
                                                                                  )?.toString(),
                                                                                  'empty',
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).titleMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: MediaQuery.sizeOf(context).width > 768.0 ? 18.0 : 16.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      }).divide(SizedBox(
                                                                          height:
                                                                              5.0)),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      if (getJsonField(
                                                        sectionItem,
                                                        r'''$.details.links.links[0]''',
                                                      ))
                                                        Builder(
                                                          builder: (context) {
                                                            final link =
                                                                getJsonField(
                                                              sectionItem,
                                                              r'''$.details.links.links''',
                                                            ).toList();

                                                            return Wrap(
                                                              spacing: 10.0,
                                                              runSpacing: 10.0,
                                                              alignment:
                                                                  WrapAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  WrapCrossAlignment
                                                                      .start,
                                                              direction: Axis
                                                                  .horizontal,
                                                              runAlignment:
                                                                  WrapAlignment
                                                                      .start,
                                                              verticalDirection:
                                                                  VerticalDirection
                                                                      .down,
                                                              clipBehavior:
                                                                  Clip.none,
                                                              children:
                                                                  List.generate(
                                                                      link.length,
                                                                      (linkIndex) {
                                                                final linkItem =
                                                                    link[
                                                                        linkIndex];
                                                                return InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    // Open Link
                                                                    await launchURL(
                                                                        valueOrDefault<
                                                                            String>(
                                                                      getJsonField(
                                                                        linkItem,
                                                                        r'''$.link''',
                                                                      )?.toString(),
                                                                      'Title',
                                                                    ));
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        60.0,
                                                                    constraints:
                                                                        BoxConstraints(
                                                                      minWidth:
                                                                          100.0,
                                                                    ),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey4,
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          5.0,
                                                                          10.0,
                                                                          10.0,
                                                                          10.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children:
                                                                            [
                                                                          Flexible(
                                                                            child:
                                                                                Icon(
                                                                              Icons.link,
                                                                              color: FlutterFlowTheme.of(context).main,
                                                                              size: MediaQuery.sizeOf(context).width > 768.0 ? 28.0 : 24.0,
                                                                            ),
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Text(
                                                                              getJsonField(
                                                                                linkItem,
                                                                                r'''$.title''',
                                                                              ).toString(),
                                                                              style: FlutterFlowTheme.of(context).titleMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: MediaQuery.sizeOf(context).width > 768.0 ? 18.0 : 14.0,
                                                                                    letterSpacing: 0.5,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 4.0)).addToStart(SizedBox(width: 8.0)).addToEnd(SizedBox(width: 8.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }),
                                                            );
                                                          },
                                                        ),
                                                      if (getJsonField(
                                                        sectionItem,
                                                        r'''$.details.comments[0]''',
                                                      ))
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      5.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    final comment =
                                                                        getJsonField(
                                                                      sectionItem,
                                                                      r'''$.details.comments''',
                                                                    ).toList();

                                                                    return Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: List.generate(
                                                                          comment
                                                                              .length,
                                                                          (commentIndex) {
                                                                        final commentItem =
                                                                            comment[commentIndex];
                                                                        return Container(
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                            border:
                                                                                Border.all(
                                                                              color: FlutterFlowTheme.of(context).grey4,
                                                                              width: 1.0,
                                                                            ),
                                                                          ),
                                                                          child:
                                                                              Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                20.0,
                                                                                25.0,
                                                                                20.0,
                                                                                25.0),
                                                                            child:
                                                                                Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              children: [
                                                                                Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  children: [
                                                                                    Icon(
                                                                                      Icons.comment_outlined,
                                                                                      color: FlutterFlowTheme.of(context).main,
                                                                                      size: MediaQuery.sizeOf(context).width > 768.0 ? 22.0 : 20.0,
                                                                                    ),
                                                                                    Text(
                                                                                      valueOrDefault<String>(
                                                                                        () {
                                                                                          if (_model.getMoodbaord?.firstOrNull?.mdbLanguage == MdbLanguage.English.name) {
                                                                                            return 'Comment';
                                                                                          } else if (_model.getMoodbaord?.firstOrNull?.mdbLanguage == MdbLanguage.Russian.name) {
                                                                                            return 'Комментарий';
                                                                                          } else if (_model.getMoodbaord?.firstOrNull?.mdbLanguage == MdbLanguage.Ukrainian.name) {
                                                                                            return 'Коментар';
                                                                                          } else if (_model.getMoodbaord?.firstOrNull?.mdbLanguage == MdbLanguage.Cestina.name) {
                                                                                            return 'Poznámka';
                                                                                          } else {
                                                                                            return 'Комментарий';
                                                                                          }
                                                                                        }(),
                                                                                        'Комментарий',
                                                                                      ),
                                                                                      style: FlutterFlowTheme.of(context).titleMedium.override(
                                                                                            font: GoogleFonts.inter(
                                                                                              fontWeight: FontWeight.w600,
                                                                                              fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                            ),
                                                                                            color: FlutterFlowTheme.of(context).main,
                                                                                            fontSize: MediaQuery.sizeOf(context).width > 768.0 ? 18.0 : 16.0,
                                                                                            letterSpacing: 0.5,
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                  ].divide(SizedBox(width: 8.0)),
                                                                                ),
                                                                                Divider(
                                                                                  thickness: 0.5,
                                                                                  color: FlutterFlowTheme.of(context).grey4,
                                                                                ),
                                                                                Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  children: [
                                                                                    Flexible(
                                                                                      child: Text(
                                                                                        commentItem.toString(),
                                                                                        style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                              font: GoogleFonts.inter(
                                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                              ),
                                                                                              fontSize: MediaQuery.sizeOf(context).width > 768.0 ? 16.0 : 14.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }).divide(SizedBox(
                                                                          height:
                                                                              15.0)),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                    ].divide(
                                                        SizedBox(height: 15.0)),
                                                  ),
                                                );
                                              }).divide(SizedBox(height: 25.0)),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 1.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 30.0, 0.0, 0.0),
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Builder(
                                                  builder: (context) {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    8.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    8.0),
                                                          ),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .grey4,
                                                            width: 0.5,
                                                          ),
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
                                                                          0.0,
                                                                          20.0,
                                                                          0.0),
                                                              child: Container(
                                                                width: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .MobileWidth
                                                                          .toDouble()) {
                                                                    return 355.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()) {
                                                                    return 600.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletLandscapeWidth
                                                                          .toDouble()) {
                                                                    return 900.0;
                                                                  } else {
                                                                    return 1000.0;
                                                                  }
                                                                }(),
                                                                decoration:
                                                                    BoxDecoration(),
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        await launchURL(
                                                                            FFAppConstants.MainAppUrl);
                                                                      },
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children:
                                                                            [
                                                                          Container(
                                                                            width:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width < FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 15.0;
                                                                              } else if (MediaQuery.sizeOf(context).width < FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 20.0;
                                                                              } else if (MediaQuery.sizeOf(context).width < FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 25.0;
                                                                              } else {
                                                                                return 30.0;
                                                                              }
                                                                            }(),
                                                                            height:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width < FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 15.0;
                                                                              } else if (MediaQuery.sizeOf(context).width < FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 20.0;
                                                                              } else if (MediaQuery.sizeOf(context).width < FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 25.0;
                                                                              } else {
                                                                                return 30.0;
                                                                              }
                                                                            }(),
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              image: DecorationImage(
                                                                                fit: BoxFit.cover,
                                                                                image: Image.asset(
                                                                                  'assets/images/MainLogo.png',
                                                                                ).image,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '98e8drvc' /* Moodpic */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).titleMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                      return 10.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                      return 14.0;
                                                                                    } else {
                                                                                      return 16.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 15.0)),
                                                                      ),
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children:
                                                                          [
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            // Instagram
                                                                            await launchURL(FFAppConstants.InstagramUrl);
                                                                          },
                                                                          child:
                                                                              FaIcon(
                                                                            FontAwesomeIcons.instagram,
                                                                            color:
                                                                                Color(0xFF5F6368),
                                                                            size: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()
                                                                                ? 18.0
                                                                                : 22.0,
                                                                          ),
                                                                        ),
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            // Pinterest
                                                                            await launchURL(FFAppConstants.PinterestUrl);
                                                                          },
                                                                          child:
                                                                              FaIcon(
                                                                            FontAwesomeIcons.pinterestP,
                                                                            color:
                                                                                Color(0xFF5F6368),
                                                                            size: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()
                                                                                ? 18.0
                                                                                : 22.0,
                                                                          ),
                                                                        ),
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            await launchURL(FFAppConstants.EmailUrl);
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.mail_outline_rounded,
                                                                            color:
                                                                                Color(0xFF5F6368),
                                                                            size: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()
                                                                                ? 18.0
                                                                                : 22.0,
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 20.0)),
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            InkWell(
                                                                              splashColor: Colors.transparent,
                                                                              focusColor: Colors.transparent,
                                                                              hoverColor: Colors.transparent,
                                                                              highlightColor: Colors.transparent,
                                                                              onTap: () async {
                                                                                // Privacy

                                                                                context.goNamed(
                                                                                  PrivacyWidget.routeName,
                                                                                  extra: <String, dynamic>{
                                                                                    '__transition_info__': TransitionInfo(
                                                                                      hasTransition: true,
                                                                                      transitionType: PageTransitionType.fade,
                                                                                      duration: Duration(milliseconds: 0),
                                                                                    ),
                                                                                  },
                                                                                );
                                                                              },
                                                                              child: Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  'i75x3foh' /* Privacy Policy */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).grey2,
                                                                                      fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble() ? 10.0 : 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            InkWell(
                                                                              splashColor: Colors.transparent,
                                                                              focusColor: Colors.transparent,
                                                                              hoverColor: Colors.transparent,
                                                                              highlightColor: Colors.transparent,
                                                                              onTap: () async {
                                                                                // Terms

                                                                                context.goNamed(
                                                                                  TermsWidget.routeName,
                                                                                  extra: <String, dynamic>{
                                                                                    '__transition_info__': TransitionInfo(
                                                                                      hasTransition: true,
                                                                                      transitionType: PageTransitionType.fade,
                                                                                      duration: Duration(milliseconds: 0),
                                                                                    ),
                                                                                  },
                                                                                );
                                                                              },
                                                                              child: Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  '1z25e64u' /* Terms and Conditions */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).grey2,
                                                                                      fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble() ? 10.0 : 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 15.0)),
                                                                    ),
                                                                  ],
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
                                                              child: Container(
                                                                width: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .MobileWidth
                                                                          .toDouble()) {
                                                                    return 355.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()) {
                                                                    return 600.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletLandscapeWidth
                                                                          .toDouble()) {
                                                                    return 900.0;
                                                                  } else {
                                                                    return 1000.0;
                                                                  }
                                                                }(),
                                                                decoration:
                                                                    BoxDecoration(),
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Text(
                                                                          FFAppConstants
                                                                              .YearsReserved,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF5F6368),
                                                                                fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble() ? 10.0 : 12.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'mbyr3mlj' /* All rights reserved. */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey2,
                                                                                fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble() ? 10.0 : 12.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ]
                                                              .divide(SizedBox(
                                                                  height: 15.0))
                                                              .addToStart(
                                                                  SizedBox(
                                                                      height:
                                                                          50.0))
                                                              .addToEnd(SizedBox(
                                                                  height:
                                                                      50.0)),
                                                        ),
                                                      );
                                                    } else {
                                                      return Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    0.0),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    0.0),
                                                            topLeft:
                                                                Radius.circular(
                                                                    8.0),
                                                            topRight:
                                                                Radius.circular(
                                                                    8.0),
                                                          ),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .grey4,
                                                            width: 0.5,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            InkWell(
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
                                                                // Home Page
                                                                await launchURL(
                                                                    FFAppConstants
                                                                        .MainAppUrl);
                                                              },
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Container(
                                                                    width: 24.0,
                                                                    height:
                                                                        24.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      image:
                                                                          DecorationImage(
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        image: Image
                                                                            .asset(
                                                                          'assets/images/MainLogo.png',
                                                                        ).image,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '25nssn16' /* Moodpic */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        10.0)),
                                                              ),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    // Privacy

                                                                    context
                                                                        .goNamed(
                                                                      PrivacyWidget
                                                                          .routeName,
                                                                      extra: <String,
                                                                          dynamic>{
                                                                        '__transition_info__':
                                                                            TransitionInfo(
                                                                          hasTransition:
                                                                              true,
                                                                          transitionType:
                                                                              PageTransitionType.fade,
                                                                          duration:
                                                                              Duration(milliseconds: 0),
                                                                        ),
                                                                      },
                                                                    );
                                                                  },
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'reg358n5' /* Privacy Policy */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()
                                                                              ? 10.0
                                                                              : 12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    // Terms

                                                                    context
                                                                        .goNamed(
                                                                      TermsWidget
                                                                          .routeName,
                                                                      extra: <String,
                                                                          dynamic>{
                                                                        '__transition_info__':
                                                                            TransitionInfo(
                                                                          hasTransition:
                                                                              true,
                                                                          transitionType:
                                                                              PageTransitionType.fade,
                                                                          duration:
                                                                              Duration(milliseconds: 0),
                                                                        ),
                                                                      },
                                                                    );
                                                                  },
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'xde836n5' /* Terms and Conditions */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          fontSize: MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()
                                                                              ? 10.0
                                                                              : 12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 10.0)),
                                                            ),
                                                            Divider(
                                                              thickness: 0.3,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .grey4,
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    // Instagram
                                                                    await launchURL(
                                                                        FFAppConstants
                                                                            .InstagramUrl);
                                                                  },
                                                                  child: FaIcon(
                                                                    FontAwesomeIcons
                                                                        .instagram,
                                                                    color: Color(
                                                                        0xFF5F6368),
                                                                    size: MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth.toDouble()
                                                                        ? 18.0
                                                                        : 22.0,
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    // Pinterest
                                                                    await launchURL(
                                                                        FFAppConstants
                                                                            .PinterestUrl);
                                                                  },
                                                                  child: FaIcon(
                                                                    FontAwesomeIcons
                                                                        .pinterestP,
                                                                    color: Color(
                                                                        0xFF5F6368),
                                                                    size: MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth.toDouble()
                                                                        ? 18.0
                                                                        : 22.0,
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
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
                                                                    await launchURL(
                                                                        FFAppConstants
                                                                            .EmailUrl);
                                                                  },
                                                                  child: Icon(
                                                                    Icons
                                                                        .mail_outline_rounded,
                                                                    color: Color(
                                                                        0xFF5F6368),
                                                                    size: MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth.toDouble()
                                                                        ? 18.0
                                                                        : 22.0,
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 20.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Text(
                                                                  FFAppConstants
                                                                      .YearsReserved,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                            0xFF5F6368),
                                                                        fontSize: MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.TabletPortraitWidth.toDouble()
                                                                            ? 10.0
                                                                            : 12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'j2q79o3o' /* All rights reserved. */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize: MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.TabletPortraitWidth.toDouble()
                                                                            ? 10.0
                                                                            : 12.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ],
                                                            ),
                                                          ]
                                                              .divide(SizedBox(
                                                                  height: 10.0))
                                                              .addToStart(
                                                                  SizedBox(
                                                                      height:
                                                                          10.0))
                                                              .addToEnd(SizedBox(
                                                                  height:
                                                                      20.0)),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ]
                                      .divide(SizedBox(
                                          height:
                                              MediaQuery.sizeOf(context).width <
                                                      FFAppConstants.MobileWidth
                                                          .toDouble()
                                                  ? 15.0
                                                  : 25.0))
                                      .addToStart(SizedBox(height: 10.0)),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
