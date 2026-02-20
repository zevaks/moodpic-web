import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'moodpic_copy_model.dart';
export 'moodpic_copy_model.dart';

class MoodpicCopyWidget extends StatefulWidget {
  const MoodpicCopyWidget({super.key});

  static String routeName = 'MoodpicCopy';
  static String routePath = '/archived-copy-moodpic';

  @override
  State<MoodpicCopyWidget> createState() => _MoodpicCopyWidgetState();
}

class _MoodpicCopyWidgetState extends State<MoodpicCopyWidget>
    with TickerProviderStateMixin {
  late MoodpicCopyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MoodpicCopyModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // Loading Completed
      _model.isPageLoading = false;
      safeSetState(() {});
    });

    _model.question1ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question2ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question3ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question4ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question5ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question6ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question7ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.question8ExpandableController =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    animationsMap.addAll({
      'iconOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2000.0.ms,
            begin: 1.0,
            end: -1.0,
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
        title: 'MoodpicCopy',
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
              backgroundColor: FlutterFlowTheme.of(context).white,
              body: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Container(
                  height: MediaQuery.sizeOf(context).height * 1.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).white,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      if (_model.isPageLoading) {
                        return Container(
                          width: 50.0,
                          height: 50.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).background,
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
                        return Stack(
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.08, -0.24),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/images/4Vector2x.png',
                                  height: 200.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(1.03, 0.37),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/images/6Vector2x.png',
                                  height: 200.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(-1.07, 0.93),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/images/11Vector2x.png',
                                  height: 200.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(1.02, -0.82),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/images/3Vector2X.png',
                                  height: 200.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                height: MediaQuery.sizeOf(context).height * 1.0,
                                decoration: BoxDecoration(),
                                alignment: AlignmentDirectional(0.0, -1.0),
                                child: Container(
                                  width: valueOrDefault<double>(
                                    () {
                                      if (MediaQuery.sizeOf(context).width >
                                          1280.0) {
                                        return 1100.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width >
                                          768.0) {
                                        return (MediaQuery.sizeOf(context)
                                                .width *
                                            0.8);
                                      } else {
                                        return MediaQuery.sizeOf(context).width;
                                      }
                                    }(),
                                    1100.0,
                                  ),
                                  decoration: BoxDecoration(),
                                  child: SingleChildScrollView(
                                    controller:
                                        _model.flexiMainColumnScrollController,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        StickyHeader(
                                          overlapHeaders: false,
                                          header: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .white,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/MainLogo.png',
                                                          width: () {
                                                            if (MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                1024.0) {
                                                              return 50.0;
                                                            } else if (MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width >
                                                                768.0) {
                                                              return 40.0;
                                                            } else {
                                                              return 30.0;
                                                            }
                                                          }(),
                                                          height: () {
                                                            if (MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                1024.0) {
                                                              return 50.0;
                                                            } else if (MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width >
                                                                768.0) {
                                                              return 40.0;
                                                            } else {
                                                              return 30.0;
                                                            }
                                                          }(),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Text(
                                                        FFAppConstants.AppName,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        1024.0) {
                                                                      return 28.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0) {
                                                                      return 24.0;
                                                                    } else {
                                                                      return 20.0;
                                                                    }
                                                                  }(),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 16.0)),
                                                  ),
                                                ),
                                                if (responsiveVisibility(
                                                  context: context,
                                                  phone: false,
                                                ))
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      if (false)
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            await _model
                                                                .flexiMainColumnScrollController
                                                                ?.animateTo(
                                                              0,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      100),
                                                              curve:
                                                                  Curves.ease,
                                                            );
                                                          },
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'douaakp5' /* Возможности */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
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
                                                        onTap: () async {
                                                          // Open Moodboard Example
                                                          await launchURL(
                                                              'https://moodpic.app/moodboard/8241c84c-aac5-4024-b51a-885c1913fb0c');
                                                        },
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '0t39t3bk' /* Мудборд демо */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 18.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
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
                                                        onTap: () async {
                                                          context.goNamed(
                                                            ContactsWidget
                                                                .routeName,
                                                            extra: <String,
                                                                dynamic>{
                                                              '__transition_info__':
                                                                  TransitionInfo(
                                                                hasTransition:
                                                                    true,
                                                                transitionType:
                                                                    PageTransitionType
                                                                        .fade,
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        0),
                                                              ),
                                                            },
                                                          );
                                                        },
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'neayfwze' /* Контакты */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 18.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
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
                                                        onTap: () async {
                                                          await action_blocks
                                                              .appleURLAppStore(
                                                                  context);
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .main,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        50.0),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        17.0,
                                                                        17.0,
                                                                        17.0,
                                                                        17.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '9fqit07b' /* Скачать */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .white,
                                                                    fontSize:
                                                                        18.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 45.0)),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          content: SingleChildScrollView(
                                            primary: false,
                                            controller: _model
                                                .columnContentScrollController,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .RightPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                ),
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .LeftPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                )),
                                                    child: Flex(
                                                      direction: (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? Axis.horizontal
                                                          : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        AutoSizeText(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'a23ry5pe' /* Создание мудбордов и эффективн... */,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      minFontSize:
                                                                          24.0,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 46.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 36.0;
                                                                              } else {
                                                                                return 24.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '5nqayjzj' /* в одном месте  */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .displayMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              Color(0xFFFFB235),
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width >
                                                                                1024.0) {
                                                                              return 46.0;
                                                                            } else if (MediaQuery.sizeOf(context).width >
                                                                                768.0) {
                                                                              return 36.0;
                                                                            } else {
                                                                              return 24.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .displayMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .displayMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          20.0,
                                                                          0.0,
                                                                          20.0),
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'bj4sa2oy' /* Сделайте вашу фотосессию безуп... */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .headlineMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF413446),
                                                                              fontSize: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 20.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 16.0;
                                                                                } else {
                                                                                  return 12.0;
                                                                                }
                                                                              }(),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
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
                                                                      await action_blocks
                                                                          .appleURLAppStore(
                                                                              context);
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 60.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 55.0;
                                                                        } else {
                                                                          return 50.0;
                                                                        }
                                                                      }(),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFF2E2532),
                                                                        borderRadius:
                                                                            BorderRadius.circular(100.0),
                                                                      ),
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children:
                                                                            [
                                                                          FaIcon(
                                                                            FontAwesomeIcons.apple,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            size:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 24.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 22.0;
                                                                              } else {
                                                                                return 20.0;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          Column(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  'yprr24nw' /* Загрузите в */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).white,
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 12.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 10.0;
                                                                                        } else {
                                                                                          return 8.0;
                                                                                        }
                                                                                      }(),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  'w5tfgkv9' /* App Store */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).white,
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 12.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 10.0;
                                                                                        } else {
                                                                                          return 8.0;
                                                                                        }
                                                                                      }(),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width:
                                                                                () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 30.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 15.0;
                                                                          }
                                                                        }())).addToEnd(SizedBox(width:
                                                                                () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 35.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 25.0;
                                                                          } else {
                                                                            return 15.0;
                                                                          }
                                                                        }())),
                                                                      ),
                                                                    ),
                                                                  ),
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
                                                                      await action_blocks
                                                                          .googleURLAppStore(
                                                                              context);
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      height:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 60.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 55.0;
                                                                        } else {
                                                                          return 50.0;
                                                                        }
                                                                      }(),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFF2E2532),
                                                                        borderRadius:
                                                                            BorderRadius.circular(100.0),
                                                                      ),
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          FaIcon(
                                                                            FontAwesomeIcons.googlePlay,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            size:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 24.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 22.0;
                                                                              } else {
                                                                                return 20.0;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          Column(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  'egtgmhgo' /* Загрузите в */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).white,
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 12.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 10.0;
                                                                                        } else {
                                                                                          return 8.0;
                                                                                        }
                                                                                      }(),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  '5nfd0lsk' /* Google Play */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).white,
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 12.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 10.0;
                                                                                        } else {
                                                                                          return 8.0;
                                                                                        }
                                                                                      }(),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width:
                                                                                () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 30.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 15.0;
                                                                          }
                                                                        }())).addToEnd(SizedBox(width:
                                                                                () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 35.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 25.0;
                                                                          } else {
                                                                            return 15.0;
                                                                          }
                                                                        }())),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(
                                                                    SizedBox(
                                                                        width:
                                                                            () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 30.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 20.0;
                                                                  } else {
                                                                    return 10.0;
                                                                  }
                                                                }())),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/1Vector2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 300.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 250.0;
                                                                  } else {
                                                                    return 200.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/Mdb2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 350.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 300.0;
                                                                  } else {
                                                                    return 250.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? SizedBox(
                                                              width: 20.0)
                                                          : SizedBox(
                                                              height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .RightPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                ),
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .LeftPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                )),
                                                    child: Flex(
                                                      direction: (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? Axis.horizontal
                                                          : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/2Vector2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/1Half2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Flexible(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'l5wbu9z4' /* Создавайте мудборды без усилий... */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 36.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 30.0;
                                                                              } else {
                                                                                return 24.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        RichText(
                                                                      textScaler:
                                                                          MediaQuery.of(context)
                                                                              .textScaler,
                                                                      text:
                                                                          TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '9qlm9knw' /* Больше не теряйте свою творчес... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'gr5jmo2p' /* важные детали   */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).displaySmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'inxmn4rz' /* в одно место, чтобы оптимизиро... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          )
                                                                        ],
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .headlineMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF413446),
                                                                              fontSize: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 20.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 16.0;
                                                                                } else {
                                                                                  return 12.0;
                                                                                }
                                                                              }(),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 20.0)),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? SizedBox(
                                                              width: 20.0)
                                                          : SizedBox(
                                                              height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .RightPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                ),
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .LeftPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                )),
                                                    child: Flex(
                                                      direction: (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? Axis.horizontal
                                                          : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Visibility(
                                                          visible:
                                                              responsiveVisibility(
                                                            context: context,
                                                            tablet: false,
                                                            tabletLandscape:
                                                                false,
                                                            desktop: false,
                                                          ),
                                                          child: Stack(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/5Vector2x.png',
                                                                  height: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        1024.0) {
                                                                      return 250.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0) {
                                                                      return 200.0;
                                                                    } else {
                                                                      return 150.0;
                                                                    }
                                                                  }(),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/2Half2x.png',
                                                                  height: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        1024.0) {
                                                                      return 250.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0) {
                                                                      return 200.0;
                                                                    } else {
                                                                      return 150.0;
                                                                    }
                                                                  }(),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'wi7bs6ut' /* Галерея изображений — правильн... */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 46.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 36.0;
                                                                              } else {
                                                                                return 24.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        RichText(
                                                                      textScaler:
                                                                          MediaQuery.of(context)
                                                                              .textScaler,
                                                                      text:
                                                                          TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '6hh3oq28' /* Попрощайтесь с беспорядком — о... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '4t8jbfmd' /* папкам,  */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).displaySmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '13oxgoeg' /* чтобы каждый ресурс был всегда... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          )
                                                                        ],
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .headlineMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF413446),
                                                                              fontSize: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 20.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 16.0;
                                                                                } else {
                                                                                  return 12.0;
                                                                                }
                                                                              }(),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 20.0)),
                                                          ),
                                                        ),
                                                        Visibility(
                                                          visible:
                                                              responsiveVisibility(
                                                            context: context,
                                                            phone: false,
                                                          ),
                                                          child: Stack(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/5Vector2x.png',
                                                                  height: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        1024.0) {
                                                                      return 250.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0) {
                                                                      return 200.0;
                                                                    } else {
                                                                      return 150.0;
                                                                    }
                                                                  }(),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/2Half2x.png',
                                                                  height: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        1024.0) {
                                                                      return 250.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0) {
                                                                      return 200.0;
                                                                    } else {
                                                                      return 150.0;
                                                                    }
                                                                  }(),
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? SizedBox(
                                                              width: 20.0)
                                                          : SizedBox(
                                                              height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .RightPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                ),
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .LeftPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                )),
                                                    child: Flex(
                                                      direction: (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? Axis.horizontal
                                                          : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/7Vector2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/3Half2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Flexible(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'hiwfmmh4' /* Для клиентов не требуется скач... */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 36.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 30.0;
                                                                              } else {
                                                                                return 24.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        RichText(
                                                                      textScaler:
                                                                          MediaQuery.of(context)
                                                                              .textScaler,
                                                                      text:
                                                                          TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '3e4ga4am' /* Мгновенно делитесь мудбордами ... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'hy533xer' /* не требуется скачивать приложе... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).displaySmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                ),
                                                                          ),
                                                                          TextSpan(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'ee8ktq6f' /* для клиентов. */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF413446),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 20.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 16.0;
                                                                                    } else {
                                                                                      return 12.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                          )
                                                                        ],
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .headlineMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                              color: Color(0xFF413446),
                                                                              fontSize: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 20.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 16.0;
                                                                                } else {
                                                                                  return 12.0;
                                                                                }
                                                                              }(),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 20.0)),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >
                                                                  768.0
                                                              ? true
                                                              : false)
                                                          ? SizedBox(
                                                              width: 20.0)
                                                          : SizedBox(
                                                              height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Flex(
                                                    direction: (MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                768.0
                                                            ? true
                                                            : false)
                                                        ? Axis.horizontal
                                                        : Axis.vertical,
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Visibility(
                                                        visible:
                                                            responsiveVisibility(
                                                          context: context,
                                                          tablet: false,
                                                          tabletLandscape:
                                                              false,
                                                          desktop: false,
                                                        ),
                                                        child: Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/9Vector2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/4Half2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Flexible(
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'h828jx2n' /* Встроенный календарь. */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .displayMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width >
                                                                                1024.0) {
                                                                              return 36.0;
                                                                            } else if (MediaQuery.sizeOf(context).width >
                                                                                768.0) {
                                                                              return 30.0;
                                                                            } else {
                                                                              return 24.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .displayMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .displayMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Flexible(
                                                                  child:
                                                                      RichText(
                                                                    textScaler:
                                                                        MediaQuery.of(context)
                                                                            .textScaler,
                                                                    text:
                                                                        TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            'z7adyua1' /* Упростите планирование -  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .headlineMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF413446),
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 20.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 16.0;
                                                                                  } else {
                                                                                    return 12.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            'qbr2gm67' /* планируйте  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .displaySmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF413446),
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 20.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 16.0;
                                                                                  } else {
                                                                                    return 12.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            'r3txq841' /* фотосессии и  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .headlineMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF413446),
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 20.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 16.0;
                                                                                  } else {
                                                                                    return 12.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            'c7p0air7' /* отслеживайте  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .displaySmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF413446),
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 20.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 16.0;
                                                                                  } else {
                                                                                    return 12.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              FFLocalizations.of(context).getText(
                                                                            'b0osztk7' /* дедлайны, не переключаясь межд... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .headlineMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                ),
                                                                                color: Color(0xFF413446),
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 20.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 16.0;
                                                                                  } else {
                                                                                    return 12.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                              ),
                                                                        )
                                                                      ],
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                Color(0xFF413446),
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                return 20.0;
                                                                              } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                return 16.0;
                                                                              } else {
                                                                                return 12.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 20.0)),
                                                        ),
                                                      ),
                                                      Visibility(
                                                        visible:
                                                            responsiveVisibility(
                                                          context: context,
                                                          phone: false,
                                                        ),
                                                        child: Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/9Vector2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/4Half2x.png',
                                                                height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      1024.0) {
                                                                    return 250.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >
                                                                      768.0) {
                                                                    return 200.0;
                                                                  } else {
                                                                    return 150.0;
                                                                  }
                                                                }(),
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ].divide((MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >
                                                                768.0
                                                            ? true
                                                            : false)
                                                        ? SizedBox(width: 20.0)
                                                        : SizedBox(
                                                            height: 20.0)),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0,
                                                          valueOrDefault<
                                                              double>(
                                                            FFAppConstants
                                                                    .RightPadding
                                                                .toDouble(),
                                                            0.0,
                                                          ),
                                                          0.0,
                                                          valueOrDefault<
                                                              double>(
                                                            FFAppConstants
                                                                    .LeftPadding
                                                                .toDouble(),
                                                            0.0,
                                                          )),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFFFFF7EB),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        Padding(
                                                          padding: EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  valueOrDefault<
                                                                      double>(
                                                                    () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          1024.0) {
                                                                        return 50.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          768.0) {
                                                                        return 40.0;
                                                                      } else {
                                                                        return 30.0;
                                                                      }
                                                                    }(),
                                                                    0.0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      double>(
                                                                    () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          1024.0) {
                                                                        return 50.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          768.0) {
                                                                        return 40.0;
                                                                      } else {
                                                                        return 30.0;
                                                                      }
                                                                    }(),
                                                                    0.0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      double>(
                                                                    () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          1024.0) {
                                                                        return 50.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          768.0) {
                                                                        return 40.0;
                                                                      } else {
                                                                        return 30.0;
                                                                      }
                                                                    }(),
                                                                    0.0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      double>(
                                                                    () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          1024.0) {
                                                                        return 50.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          768.0) {
                                                                        return 40.0;
                                                                      } else {
                                                                        return 30.0;
                                                                      }
                                                                    }(),
                                                                    0.0,
                                                                  )),
                                                          child: Flex(
                                                            direction: (MediaQuery.sizeOf(context)
                                                                            .width >
                                                                        768.0
                                                                    ? true
                                                                    : false)
                                                                ? Axis
                                                                    .horizontal
                                                                : Axis.vertical,
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Expanded(
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Flexible(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '3dve1nym' /* Откройте для себя силу идеальн... */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).displayMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 36.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 30.0;
                                                                                    } else {
                                                                                      return 24.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Flexible(
                                                                          child:
                                                                              RichText(
                                                                            textScaler:
                                                                                MediaQuery.of(context).textScaler,
                                                                            text:
                                                                                TextSpan(
                                                                              children: [
                                                                                TextSpan(
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'dsgzrn4q' /* Откройте живой пример и посмот... */,
                                                                                  ),
                                                                                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF413446),
                                                                                        fontSize: () {
                                                                                          if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                            return 20.0;
                                                                                          } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                            return 16.0;
                                                                                          } else {
                                                                                            return 12.0;
                                                                                          }
                                                                                        }(),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'ii1q05uc' /* просматривать и взаимодействов... */,
                                                                                  ),
                                                                                  style: FlutterFlowTheme.of(context).displaySmall.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF413446),
                                                                                        fontSize: () {
                                                                                          if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                            return 20.0;
                                                                                          } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                            return 16.0;
                                                                                          } else {
                                                                                            return 12.0;
                                                                                          }
                                                                                        }(),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).displaySmall.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                      ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'bc22pl6o' /* с вашим творческим видением. */,
                                                                                  ),
                                                                                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                        ),
                                                                                        color: Color(0xFF413446),
                                                                                        fontSize: () {
                                                                                          if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                            return 20.0;
                                                                                          } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                            return 16.0;
                                                                                          } else {
                                                                                            return 12.0;
                                                                                          }
                                                                                        }(),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                      ),
                                                                                )
                                                                              ],
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: Color(0xFF413446),
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 20.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 16.0;
                                                                                      } else {
                                                                                        return 12.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Container(
                                                                          height:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width >
                                                                                1024.0) {
                                                                              return 60.0;
                                                                            } else if (MediaQuery.sizeOf(context).width >
                                                                                768.0) {
                                                                              return 55.0;
                                                                            } else {
                                                                              return 50.0;
                                                                            }
                                                                          }(),
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                Color(0xFF2E2532),
                                                                            borderRadius:
                                                                                BorderRadius.circular(100.0),
                                                                          ),
                                                                          alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            children:
                                                                                [
                                                                              Icon(
                                                                                Icons.arrow_outward_outlined,
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                size: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 24.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 22.0;
                                                                                  } else {
                                                                                    return 20.0;
                                                                                  }
                                                                                }(),
                                                                              ),
                                                                              Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: [
                                                                                  Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'j0uspl86' /* Посмотреть демо мудборда */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                          font: GoogleFonts.inter(
                                                                                            fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: () {
                                                                                            if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                              return 12.0;
                                                                                            } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                              return 10.0;
                                                                                            } else {
                                                                                              return 10.0;
                                                                                            }
                                                                                          }(),
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width: 30.0)).addToEnd(SizedBox(width: 35.0)),
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 30.0)),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          20.0)),
                                                                ),
                                                              ),
                                                              Stack(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                children: [
                                                                  ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    child: Image
                                                                        .asset(
                                                                      'assets/images/1Media2x.png',
                                                                      height:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 250.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 200.0;
                                                                        } else {
                                                                          return 150.0;
                                                                        }
                                                                      }(),
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ]
                                                                .divide((MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? true
                                                                        : false)
                                                                    ? SizedBox(
                                                                        width:
                                                                            20.0)
                                                                    : SizedBox(
                                                                        height:
                                                                            20.0))
                                                                .addToStart((MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? true
                                                                        : false)
                                                                    ? SizedBox(
                                                                        width:
                                                                            () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 20.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 10.0;
                                                                        } else {
                                                                          return 0.0;
                                                                        }
                                                                      }())
                                                                    : SizedBox(
                                                                        height:
                                                                            () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 20.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 10.0;
                                                                        } else {
                                                                          return 0.0;
                                                                        }
                                                                      }()))
                                                                .addToEnd((MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? true
                                                                        : false)
                                                                    ? SizedBox(
                                                                        width:
                                                                            () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 20.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 10.0;
                                                                        } else {
                                                                          return 0.0;
                                                                        }
                                                                      }())
                                                                    : SizedBox(
                                                                        height:
                                                                            () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 20.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 10.0;
                                                                        } else {
                                                                          return 0.0;
                                                                        }
                                                                      }())),
                                                          ),
                                                        ),
                                                        ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          child: Image.asset(
                                                            'assets/images/10Vector2x.png',
                                                            width: 200.0,
                                                            height: 200.0,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(),
                                                  child: SingleChildScrollView(
                                                    primary: false,
                                                    controller: _model
                                                        .faqScrollController,
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'fqbj7ppf' /* FAQ */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .displayMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .displayMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          1024.0) {
                                                                        return 36.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width >
                                                                          768.0) {
                                                                        return 30.0;
                                                                      } else {
                                                                        return 24.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .displayMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .displayMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question1ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '6ra4ute7' /* Приложение бесплатное? */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '3zwuj4g6' /* Частично бесплатно, с ограниче... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question2ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'k7ws3m29' /* Могут ли клиенты просматривать... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'w3gnr2a2' /* Да! Вы можете делиться мудборд... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question3ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'ms7rw40s' /* Где я могу брать изображения д... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'td25a8b7' /* Вы можете загружать изображени... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question4ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '7kpf887i' /* Что такое галерея изображений? */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'szsc2ff6' /* Галерея изображений — это функ... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question5ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'gsa5yl7o' /* Могу ли я настраивать внешний ... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'heu2k2il' /* Да, вы можете настраивать маке... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question6ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '55gr8ihz' /* Включает ли приложение инструм... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '2gmul4jb' /* Да, есть встроенный календарь,... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question7ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '68nojpcb' /* Чем это приложение отличается ... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'zk06z1o4' /* Наше приложение объединяет все... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .background,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  color: Color(
                                                                      0x00000000),
                                                                  child:
                                                                      ExpandableNotifier(
                                                                    controller:
                                                                        _model
                                                                            .question8ExpandableController,
                                                                    child:
                                                                        ExpandablePanel(
                                                                      header:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            24.0,
                                                                            20.0,
                                                                            24.0,
                                                                            20.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'w8n2bvze' /* Могу ли я использовать приложе... */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).grey1,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 22.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 18.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      collapsed:
                                                                          Container(
                                                                        decoration:
                                                                            BoxDecoration(),
                                                                      ),
                                                                      expanded:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                24.0,
                                                                                0.0,
                                                                                24.0,
                                                                                20.0),
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'a29gt70e' /* Приложение полностью оптимизир... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).grey3,
                                                                                    fontSize: () {
                                                                                      if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                        return 18.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                        return 14.0;
                                                                                      } else {
                                                                                        return 11.0;
                                                                                      }
                                                                                    }(),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      theme:
                                                                          ExpandableThemeData(
                                                                        tapHeaderToExpand:
                                                                            true,
                                                                        tapBodyToExpand:
                                                                            false,
                                                                        tapBodyToCollapse:
                                                                            false,
                                                                        headerAlignment:
                                                                            ExpandablePanelHeaderAlignment.center,
                                                                        hasIcon:
                                                                            true,
                                                                        iconColor:
                                                                            FlutterFlowTheme.of(context).grey2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 10.0)),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .RightPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                ),
                                                                0.0,
                                                                valueOrDefault<
                                                                    double>(
                                                                  FFAppConstants
                                                                          .LeftPadding
                                                                      .toDouble(),
                                                                  0.0,
                                                                )),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFFFF7EB),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          Padding(
                                                            padding: EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    valueOrDefault<
                                                                        double>(
                                                                      () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 50.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 40.0;
                                                                        } else {
                                                                          return 30.0;
                                                                        }
                                                                      }(),
                                                                      0.0,
                                                                    ),
                                                                    valueOrDefault<
                                                                        double>(
                                                                      () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 50.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 40.0;
                                                                        } else {
                                                                          return 30.0;
                                                                        }
                                                                      }(),
                                                                      0.0,
                                                                    ),
                                                                    valueOrDefault<
                                                                        double>(
                                                                      () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 0.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 0.0;
                                                                        } else {
                                                                          return 30.0;
                                                                        }
                                                                      }(),
                                                                      0.0,
                                                                    ),
                                                                    valueOrDefault<
                                                                        double>(
                                                                      () {
                                                                        if (MediaQuery.sizeOf(context).width >
                                                                            1024.0) {
                                                                          return 50.0;
                                                                        } else if (MediaQuery.sizeOf(context).width >
                                                                            768.0) {
                                                                          return 40.0;
                                                                        } else {
                                                                          return 30.0;
                                                                        }
                                                                      }(),
                                                                      0.0,
                                                                    )),
                                                            child: Flex(
                                                              direction: (MediaQuery.sizeOf(context).width >
                                                                          768.0
                                                                      ? true
                                                                      : false)
                                                                  ? Axis
                                                                      .horizontal
                                                                  : Axis
                                                                      .vertical,
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          ClipRRect(
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                            child:
                                                                                Image.asset(
                                                                              'assets/images/MainLogo.png',
                                                                              width: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 50.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 40.0;
                                                                                } else {
                                                                                  return 30.0;
                                                                                }
                                                                              }(),
                                                                              height: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 50.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 40.0;
                                                                                } else {
                                                                                  return 30.0;
                                                                                }
                                                                              }(),
                                                                              fit: BoxFit.cover,
                                                                            ),
                                                                          ),
                                                                          Text(
                                                                            FFAppConstants.AppName,
                                                                            style: FlutterFlowTheme.of(context).titleLarge.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                  ),
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                      return 26.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                      return 22.0;
                                                                                    } else {
                                                                                      return 18.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 16.0)),
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Flexible(
                                                                            child:
                                                                                RichText(
                                                                              textScaler: MediaQuery.of(context).textScaler,
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: FFLocalizations.of(context).getText(
                                                                                      '8nkduj5b' /* Воплотите свое  */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).displayMedium.override(
                                                                                          font: GoogleFonts.inter(
                                                                                            fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                          ),
                                                                                          fontSize: () {
                                                                                            if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                              return 36.0;
                                                                                            } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                              return 30.0;
                                                                                            } else {
                                                                                              return 24.0;
                                                                                            }
                                                                                          }(),
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                  TextSpan(
                                                                                    text: FFLocalizations.of(context).getText(
                                                                                      'st4wyqa0' /* видение  */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).displayMedium.override(
                                                                                          font: GoogleFonts.inter(
                                                                                            fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).main,
                                                                                          fontSize: () {
                                                                                            if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                              return 36.0;
                                                                                            } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                              return 30.0;
                                                                                            } else {
                                                                                              return 24.0;
                                                                                            }
                                                                                          }(),
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                  TextSpan(
                                                                                    text: FFLocalizations.of(context).getText(
                                                                                      '353xvs2m' /* в жизнь с легкостью */,
                                                                                    ),
                                                                                    style: TextStyle(
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 36.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 30.0;
                                                                                        } else {
                                                                                          return 24.0;
                                                                                        }
                                                                                      }(),
                                                                                    ),
                                                                                  )
                                                                                ],
                                                                                style: FlutterFlowTheme.of(context).displayMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: () {
                                                                                        if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                          return 36.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                          return 30.0;
                                                                                        } else {
                                                                                          return 24.0;
                                                                                        }
                                                                                      }(),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).displayMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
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
                                                                              await action_blocks.appleURLAppStore(context);
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              height: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 60.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 55.0;
                                                                                } else {
                                                                                  return 50.0;
                                                                                }
                                                                              }(),
                                                                              decoration: BoxDecoration(
                                                                                color: Color(0xFF2E2532),
                                                                                borderRadius: BorderRadius.circular(100.0),
                                                                              ),
                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.min,
                                                                                children: [
                                                                                  FaIcon(
                                                                                    FontAwesomeIcons.apple,
                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                    size: 24.0,
                                                                                  ),
                                                                                  Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          'dsxa6457' /* Загрузите в */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                              font: GoogleFonts.inter(
                                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                              ),
                                                                                              color: FlutterFlowTheme.of(context).white,
                                                                                              fontSize: () {
                                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                                  return 12.0;
                                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                                  return 10.0;
                                                                                                } else {
                                                                                                  return 8.0;
                                                                                                }
                                                                                              }(),
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                      Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          '4tcllxi5' /* App Store */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                              font: GoogleFonts.inter(
                                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                              ),
                                                                                              color: FlutterFlowTheme.of(context).white,
                                                                                              fontSize: () {
                                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                                  return 12.0;
                                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                                  return 10.0;
                                                                                                } else {
                                                                                                  return 8.0;
                                                                                                }
                                                                                              }(),
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 30.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 20.0;
                                                                                  } else {
                                                                                    return 15.0;
                                                                                  }
                                                                                }())).addToEnd(SizedBox(width: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 35.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 25.0;
                                                                                  } else {
                                                                                    return 15.0;
                                                                                  }
                                                                                }())),
                                                                              ),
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
                                                                              await action_blocks.googleURLAppStore(context);
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              height: () {
                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                  return 60.0;
                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                  return 55.0;
                                                                                } else {
                                                                                  return 50.0;
                                                                                }
                                                                              }(),
                                                                              decoration: BoxDecoration(
                                                                                color: Color(0xFF2E2532),
                                                                                borderRadius: BorderRadius.circular(100.0),
                                                                              ),
                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.min,
                                                                                children: [
                                                                                  FaIcon(
                                                                                    FontAwesomeIcons.googlePlay,
                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                    size: 24.0,
                                                                                  ),
                                                                                  Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                    children: [
                                                                                      Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          'skvxrpxn' /* Загрузите в */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                              font: GoogleFonts.inter(
                                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                              ),
                                                                                              color: FlutterFlowTheme.of(context).white,
                                                                                              fontSize: () {
                                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                                  return 12.0;
                                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                                  return 10.0;
                                                                                                } else {
                                                                                                  return 8.0;
                                                                                                }
                                                                                              }(),
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                      Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          'e9x5cerb' /* Google Play */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).labelMedium.override(
                                                                                              font: GoogleFonts.inter(
                                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                              ),
                                                                                              color: FlutterFlowTheme.of(context).white,
                                                                                              fontSize: () {
                                                                                                if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                                  return 12.0;
                                                                                                } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                                  return 10.0;
                                                                                                } else {
                                                                                                  return 8.0;
                                                                                                }
                                                                                              }(),
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 30.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 20.0;
                                                                                  } else {
                                                                                    return 15.0;
                                                                                  }
                                                                                }())).addToEnd(SizedBox(width: () {
                                                                                  if (MediaQuery.sizeOf(context).width > 1024.0) {
                                                                                    return 35.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width > 768.0) {
                                                                                    return 25.0;
                                                                                  } else {
                                                                                    return 15.0;
                                                                                  }
                                                                                }())),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width:
                                                                                () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 30.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 10.0;
                                                                          }
                                                                        }())),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            20.0)),
                                                                  ),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          1.0,
                                                                          0.0),
                                                                  child: Stack(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    children: [
                                                                      ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: Image
                                                                            .asset(
                                                                          'assets/images/12Vector2x.png',
                                                                          height:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width >
                                                                                1024.0) {
                                                                              return 250.0;
                                                                            } else if (MediaQuery.sizeOf(context).width >
                                                                                768.0) {
                                                                              return 200.0;
                                                                            } else {
                                                                              return 150.0;
                                                                            }
                                                                          }(),
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                      ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: Image
                                                                            .asset(
                                                                          'assets/images/2Mdb2x.png',
                                                                          height:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width >
                                                                                1024.0) {
                                                                              return 350.0;
                                                                            } else if (MediaQuery.sizeOf(context).width >
                                                                                768.0) {
                                                                              return 300.0;
                                                                            } else {
                                                                              return 160.0;
                                                                            }
                                                                          }(),
                                                                          fit: BoxFit
                                                                              .cover,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ]
                                                                  .divide((MediaQuery.sizeOf(context).width > 768.0
                                                                          ? true
                                                                          : false)
                                                                      ? SizedBox(
                                                                          width:
                                                                              20.0)
                                                                      : SizedBox(
                                                                          height:
                                                                              20.0))
                                                                  .addToStart((MediaQuery.sizeOf(context).width > 768.0
                                                                          ? true
                                                                          : false)
                                                                      ? SizedBox(
                                                                          width:
                                                                              () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 20.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 0.0;
                                                                          }
                                                                        }())
                                                                      : SizedBox(
                                                                          height:
                                                                              () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 20.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 0.0;
                                                                          }
                                                                        }()))
                                                                  .addToEnd((MediaQuery.sizeOf(context).width >
                                                                              768.0
                                                                          ? true
                                                                          : false)
                                                                      ? SizedBox(
                                                                          width:
                                                                              () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 20.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 0.0;
                                                                          }
                                                                        }())
                                                                      : SizedBox(
                                                                          height:
                                                                              () {
                                                                          if (MediaQuery.sizeOf(context).width >
                                                                              1024.0) {
                                                                            return 20.0;
                                                                          } else if (MediaQuery.sizeOf(context).width >
                                                                              768.0) {
                                                                            return 20.0;
                                                                          } else {
                                                                            return 0.0;
                                                                          }
                                                                        }())),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    't5cerxz9' /* © */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ab3iuq73' /* 2025  */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    't66qwtc4' /* Все права защищены  */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '6ip4tft0' /* Moodpic */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(),
                                                                  mouseCursor:
                                                                      SystemMouseCursors
                                                                          .click,
                                                                  recognizer:
                                                                      TapGestureRecognizer()
                                                                        ..onTap =
                                                                            () async {
                                                                          // Open url
                                                                          await launchURL(
                                                                              'https://www.instagram.com/evakobz/');
                                                                        },
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ute8ltat' /* ® */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize: MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 14.0
                                                                        : 12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Wrap(
                                                        spacing: 30.0,
                                                        runSpacing: 0.0,
                                                        alignment: WrapAlignment
                                                            .center,
                                                        crossAxisAlignment:
                                                            WrapCrossAlignment
                                                                .start,
                                                        direction:
                                                            Axis.horizontal,
                                                        runAlignment:
                                                            WrapAlignment.start,
                                                        verticalDirection:
                                                            VerticalDirection
                                                                .down,
                                                        clipBehavior: Clip.none,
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
                                                              context.goNamed(
                                                                PrivacyWidget
                                                                    .routeName,
                                                                extra: <String,
                                                                    dynamic>{
                                                                  '__transition_info__':
                                                                      TransitionInfo(
                                                                    hasTransition:
                                                                        true,
                                                                    transitionType:
                                                                        PageTransitionType
                                                                            .fade,
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            0),
                                                                  ),
                                                                },
                                                              );
                                                            },
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'b58j07wy' /* Политика конфиденциальности */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize: MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 14.0
                                                                        : 12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                    decoration:
                                                                        TextDecoration
                                                                            .underline,
                                                                  ),
                                                            ),
                                                          ),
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
                                                              context.goNamed(
                                                                TermsWidget
                                                                    .routeName,
                                                                extra: <String,
                                                                    dynamic>{
                                                                  '__transition_info__':
                                                                      TransitionInfo(
                                                                    hasTransition:
                                                                        true,
                                                                    transitionType:
                                                                        PageTransitionType
                                                                            .fade,
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            0),
                                                                  ),
                                                                },
                                                              );
                                                            },
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'sfty91fm' /* Условия использования */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize: MediaQuery.sizeOf(context).width >
                                                                            768.0
                                                                        ? 14.0
                                                                        : 12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                    decoration:
                                                                        TextDecoration
                                                                            .underline,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ]
                                                        .divide(SizedBox(
                                                            height: 10.0))
                                                        .addToEnd(SizedBox(
                                                            height: 10.0)),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 10.0)),
                                            ),
                                          ),
                                        ),
                                      ]
                                          .divide(SizedBox(height: 20.0))
                                          .addToStart(SizedBox(height: 20.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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
