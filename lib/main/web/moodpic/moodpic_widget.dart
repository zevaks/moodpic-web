import '/components_v2/mood_board_preview_comp/mood_board_preview_comp_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'moodpic_model.dart';
export 'moodpic_model.dart';

class MoodpicWidget extends StatefulWidget {
  const MoodpicWidget({super.key});

  static String routeName = 'Moodpic';
  static String routePath = '/home';

  @override
  State<MoodpicWidget> createState() => _MoodpicWidgetState();
}

class _MoodpicWidgetState extends State<MoodpicWidget> {
  late MoodpicModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MoodpicModel());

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
        title: 'Moodpic',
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
              endDrawer: Container(
                width: MediaQuery.sizeOf(context).width * 0.75,
                child: Drawer(
                  elevation: 16.0,
                  child: WebViewAware(
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'bxr66n6q' /* Menu */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .displayMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .displayMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .displayMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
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
                          ),
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'tb10990o' /* Quick Moodpic Navigation */,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).grey3,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                // Close Drawer
                                Navigator.pop(context);
                                // Features

                                context.pushNamed(FeaturesWidget.routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Container(
                                      height: 75.0,
                                      decoration: BoxDecoration(
                                        color:
                                            FlutterFlowTheme.of(context).white,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Icon(
                                                  Icons.auto_awesome_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .main,
                                                  size: 20.0,
                                                ),
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'b4spo5bt' /* Features */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ]
                                                  .divide(SizedBox(width: 10.0))
                                                  .addToStart(
                                                      SizedBox(width: 10.0))
                                                  .addToEnd(
                                                      SizedBox(width: 10.0)),
                                            ),
                                          ),
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'o076amav' /* See what Moodpic can do for yo... */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w300,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey3,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 40.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                          ),
                                        ]
                                            .addToStart(SizedBox(height: 10.0))
                                            .addToEnd(SizedBox(height: 10.0)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Flexible(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                // Demo Moodboard
                                await launchURL(
                                    FFAppConstants.DemoMoodBoardUrl);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Container(
                                      height: 75.0,
                                      decoration: BoxDecoration(
                                        color:
                                            FlutterFlowTheme.of(context).white,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Icon(
                                                  Icons.now_widgets_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .main,
                                                  size: 20.0,
                                                ),
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '2mrd6ufw' /* Demo Moodboard */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ]
                                                  .divide(SizedBox(width: 10.0))
                                                  .addToStart(
                                                      SizedBox(width: 10.0))
                                                  .addToEnd(
                                                      SizedBox(width: 10.0)),
                                            ),
                                          ),
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '2ar2nmjs' /* Browse a sample board and work... */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w300,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey3,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 40.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                          ),
                                        ]
                                            .addToStart(SizedBox(height: 10.0))
                                            .addToEnd(SizedBox(height: 10.0)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Flexible(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                // Contacts

                                context.goNamed(
                                  ContactsWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Container(
                                      height: 75.0,
                                      decoration: BoxDecoration(
                                        color:
                                            FlutterFlowTheme.of(context).white,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Icon(
                                                  Icons.mail_outline_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .main,
                                                  size: 20.0,
                                                ),
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '04c9p7hc' /* Contacts */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ]
                                                  .divide(SizedBox(width: 10.0))
                                                  .addToStart(
                                                      SizedBox(width: 10.0))
                                                  .addToEnd(
                                                      SizedBox(width: 10.0)),
                                            ),
                                          ),
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'czxyv9cx' /* Get in touch with the Moodpic ... */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w300,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey3,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ]
                                                  .addToStart(
                                                      SizedBox(width: 40.0))
                                                  .addToEnd(
                                                      SizedBox(width: 20.0)),
                                            ),
                                          ),
                                        ]
                                            .addToStart(SizedBox(height: 10.0))
                                            .addToEnd(SizedBox(height: 10.0)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ]
                            .divide(SizedBox(height: 10.0))
                            .addToStart(SizedBox(height: 20.0))
                            .addToEnd(SizedBox(height: 20.0)),
                      ),
                    ),
                  ),
                ),
              ),
              body: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Builder(
                    builder: (context) {
                      if (MediaQuery.sizeOf(context).width >
                          FFAppConstants.MobileWidth.toDouble()) {
                        return Visibility(
                          visible: responsiveVisibility(
                            context: context,
                            phone: false,
                          ),
                          child: Material(
                            color: Colors.transparent,
                            elevation: 1.0,
                            child: Container(
                              height: 60.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).white,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 10.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: () {
                                        if (MediaQuery.sizeOf(context).width <
                                            FFAppConstants.MobileWidth
                                                .toDouble()) {
                                          return 400.0;
                                        } else if (MediaQuery.sizeOf(context)
                                                .width <
                                            FFAppConstants.TabletPortraitWidth
                                                .toDouble()) {
                                          return 460.0;
                                        } else if (MediaQuery.sizeOf(context)
                                                .width <
                                            FFAppConstants.TabletLandscapeWidth
                                                .toDouble()) {
                                          return 748.0;
                                        } else {
                                          return 1000.0;
                                        }
                                      }(),
                                      decoration: BoxDecoration(),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: () {
                                                  if (MediaQuery.sizeOf(context)
                                                          .width <
                                                      FFAppConstants.MobileWidth
                                                          .toDouble()) {
                                                    return 20.0;
                                                  } else if (MediaQuery.sizeOf(
                                                              context)
                                                          .width <
                                                      FFAppConstants
                                                              .TabletPortraitWidth
                                                          .toDouble()) {
                                                    return 30.0;
                                                  } else if (MediaQuery.sizeOf(
                                                              context)
                                                          .width <
                                                      FFAppConstants
                                                              .TabletLandscapeWidth
                                                          .toDouble()) {
                                                    return 35.0;
                                                  } else {
                                                    return 40.0;
                                                  }
                                                }(),
                                                height: () {
                                                  if (MediaQuery.sizeOf(context)
                                                          .width <
                                                      FFAppConstants.MobileWidth
                                                          .toDouble()) {
                                                    return 20.0;
                                                  } else if (MediaQuery.sizeOf(
                                                              context)
                                                          .width <
                                                      FFAppConstants
                                                              .TabletPortraitWidth
                                                          .toDouble()) {
                                                    return 30.0;
                                                  } else if (MediaQuery.sizeOf(
                                                              context)
                                                          .width <
                                                      FFAppConstants
                                                              .TabletLandscapeWidth
                                                          .toDouble()) {
                                                    return 35.0;
                                                  } else {
                                                    return 40.0;
                                                  }
                                                }(),
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: Image.asset(
                                                      'assets/images/MainLogo.png',
                                                    ).image,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  '3zys4iil' /* Moodpic */,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: () {
                                                            if (MediaQuery.sizeOf(
                                                                        context)
                                                                    .width <=
                                                                FFAppConstants
                                                                        .MobileWidth
                                                                    .toDouble()) {
                                                              return 12.0;
                                                            } else if (MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width <=
                                                                FFAppConstants
                                                                        .TabletPortraitWidth
                                                                    .toDouble()) {
                                                              return 14.0;
                                                            } else if (MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width <=
                                                                FFAppConstants
                                                                        .TabletLandscapeWidth
                                                                    .toDouble()) {
                                                              return 16.0;
                                                            } else {
                                                              return 18.0;
                                                            }
                                                          }(),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ].divide(SizedBox(width: 15.0)),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  // Features

                                                  context.goNamed(
                                                    FeaturesWidget.routeName,
                                                    extra: <String, dynamic>{
                                                      '__transition_info__':
                                                          TransitionInfo(
                                                        hasTransition: true,
                                                        transitionType:
                                                            PageTransitionType
                                                                .fade,
                                                        duration: Duration(
                                                            milliseconds: 0),
                                                      ),
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'd6d2tqiu' /* Features */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .MobileWidth
                                                                  .toDouble()) {
                                                            return 12.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()) {
                                                            return 14.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletLandscapeWidth
                                                                  .toDouble()) {
                                                            return 16.0;
                                                          } else {
                                                            return 18.0;
                                                          }
                                                        }(),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  // DemoMoodboard
                                                  await launchURL(FFAppConstants
                                                      .DemoMoodBoardUrl);
                                                },
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '8zzkvnm2' /* Demo Moodboard */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .MobileWidth
                                                                  .toDouble()) {
                                                            return 12.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()) {
                                                            return 14.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletLandscapeWidth
                                                                  .toDouble()) {
                                                            return 16.0;
                                                          } else {
                                                            return 18.0;
                                                          }
                                                        }(),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  // Contacts

                                                  context.goNamed(
                                                    ContactsWidget.routeName,
                                                    extra: <String, dynamic>{
                                                      '__transition_info__':
                                                          TransitionInfo(
                                                        hasTransition: true,
                                                        transitionType:
                                                            PageTransitionType
                                                                .fade,
                                                        duration: Duration(
                                                            milliseconds: 0),
                                                      ),
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '2vfde45m' /* Contacts */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .MobileWidth
                                                                  .toDouble()) {
                                                            return 12.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()) {
                                                            return 14.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletLandscapeWidth
                                                                  .toDouble()) {
                                                            return 16.0;
                                                          } else {
                                                            return 18.0;
                                                          }
                                                        }(),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 20.0)),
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
                      } else {
                        return Visibility(
                          visible: responsiveVisibility(
                            context: context,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ),
                          child: Material(
                            color: Colors.transparent,
                            elevation: 1.0,
                            child: Container(
                              height: 50.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).white,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: () {
                                      if (MediaQuery.sizeOf(context).width <=
                                          FFAppConstants.MobileWidth
                                              .toDouble()) {
                                        return 355.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return 460.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletLandscapeWidth
                                              .toDouble()) {
                                        return 748.0;
                                      } else {
                                        return 1000.0;
                                      }
                                    }(),
                                    decoration: BoxDecoration(),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 40.0,
                                              height: 40.0,
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: Image.asset(
                                                    'assets/images/MainLogo.png',
                                                  ).image,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              FFLocalizations.of(context)
                                                  .getText(
                                                '25fnwzcx' /* Moodpic */,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(width: 15.0)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                scaffoldKey.currentState!
                                                    .openEndDrawer();
                                              },
                                              child: Icon(
                                                Icons.menu,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                size: 24.0,
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 20.0)),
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
                    },
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Container(
                                    width: () {
                                      if (MediaQuery.sizeOf(context).width <=
                                          FFAppConstants.MobileWidth
                                              .toDouble()) {
                                        return 355.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return 460.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletLandscapeWidth
                                              .toDouble()) {
                                        return 748.0;
                                      } else {
                                        return 1000.0;
                                      }
                                    }(),
                                    height: () {
                                      if (MediaQuery.sizeOf(context).width <=
                                          FFAppConstants.MobileWidth
                                              .toDouble()) {
                                        return 800.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return 700.0;
                                      } else if (MediaQuery.sizeOf(context)
                                              .width <=
                                          FFAppConstants.TabletLandscapeWidth
                                              .toDouble()) {
                                        return 500.0;
                                      } else {
                                        return 500.0;
                                      }
                                    }(),
                                    decoration: BoxDecoration(),
                                    child: Flex(
                                      direction: (MediaQuery.sizeOf(context)
                                                  .width >
                                              FFAppConstants.TabletPortraitWidth
                                                  .toDouble())
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            width: double.infinity,
                                            height: double.infinity,
                                            decoration: BoxDecoration(),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Flexible(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .lightYellow,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Flexible(
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          20.0,
                                                                          8.0,
                                                                          20.0,
                                                                          8.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'bxixraae' /* Visual planner for Photo & Vid... */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 10.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 12.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 13.0;
                                                                            } else {
                                                                              return 14.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Builder(
                                                  builder: (context) {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .MobileWidth
                                                            .toDouble()) {
                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: RichText(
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
                                                                      'bhvxhomn' /* Construct your  */,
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
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 28.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 28.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 30.0;
                                                                            } else {
                                                                              return 32.0;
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
                                                                  TextSpan(
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'cx8082do' /* vision.  */,
                                                                    ),
                                                                    style:
                                                                        TextStyle(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '6s6bvw3w' /* Don’t just send a list. */,
                                                                    ),
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                  )
                                                                ],
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .displayMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .displayMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .displayMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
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
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    } else {
                                                      return Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: RichText(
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
                                                                      'u76astnp' /* Construct your  */,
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
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 28.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 28.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 30.0;
                                                                            } else {
                                                                              return 32.0;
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
                                                                  TextSpan(
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '1m9a2b3a' /* vision.  */,
                                                                    ),
                                                                    style:
                                                                        TextStyle(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '7z5oglns' /* Don’t just send a list. */,
                                                                    ),
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                  )
                                                                ],
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .displayMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .displayMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .displayMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 28.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 30.0;
                                                                        } else {
                                                                          return 32.0;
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
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    }
                                                  },
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'f57b6dbo' /* Move beyond flat attachments. ... */,
                                                        ),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .grey3,
                                                                  fontSize: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 14.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 16.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 16.0;
                                                                    } else {
                                                                      return 16.0;
                                                                    }
                                                                  }(),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w300,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineSmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Flex(
                                                  direction: Axis.horizontal,
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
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
                                                          // Lauch AppleStore
                                                          await launchURL(
                                                              FFAppConstants
                                                                  .appleAppStoreURL);
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .grey1,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        10.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                FaIcon(
                                                                  FontAwesomeIcons
                                                                      .apple,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .white,
                                                                  size: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else {
                                                                      return 24.0;
                                                                    }
                                                                  }(),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'vbimpiyu' /* Download on the */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w200,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else {
                                                                                return 14.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w200,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'qdhb5rwh' /* App Store */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else {
                                                                                return 14.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ]
                                                                  .divide(SizedBox(
                                                                      width:
                                                                          15.0))
                                                                  .addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0))
                                                                  .addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0)),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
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
                                                          // Launch Google Store
                                                          await launchURL(
                                                              FFAppConstants
                                                                  .googleAppStoreURL);
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .grey1,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        10.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                FaIcon(
                                                                  FontAwesomeIcons
                                                                      .google,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .white,
                                                                  size: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 22.0;
                                                                    } else {
                                                                      return 24.0;
                                                                    }
                                                                  }(),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '06l9xuc8' /* GET IT ON */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w200,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else {
                                                                                return 14.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w200,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '87744k9y' /* Google Play */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else {
                                                                                return 14.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ]
                                                                  .divide(SizedBox(
                                                                      width:
                                                                          15.0))
                                                                  .addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0))
                                                                  .addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0)),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(true
                                                      ? SizedBox(width: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .MobileWidth
                                                                  .toDouble()) {
                                                            return 20.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()) {
                                                            return 30.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .TabletLandscapeWidth
                                                                  .toDouble()) {
                                                            return 40.0;
                                                          } else {
                                                            return 50.0;
                                                          }
                                                        }())
                                                      : SizedBox(height: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .MobileWidth
                                                                  .toDouble()) {
                                                            return 20.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()) {
                                                            return 30.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              FFAppConstants
                                                                      .TabletLandscapeWidth
                                                                  .toDouble()) {
                                                            return 40.0;
                                                          } else {
                                                            return 50.0;
                                                          }
                                                        }())),
                                                ),
                                                Builder(
                                                  builder: (context) => InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      // Moodboard Preivew
                                                      await showDialog(
                                                        context: context,
                                                        builder:
                                                            (dialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding:
                                                                EdgeInsets.zero,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            alignment: AlignmentDirectional(
                                                                    0.0, 0.0)
                                                                .resolve(
                                                                    Directionality.of(
                                                                        context)),
                                                            child: WebViewAware(
                                                              child:
                                                                  GestureDetector(
                                                                onTap: () {
                                                                  FocusScope.of(
                                                                          dialogContext)
                                                                      .unfocus();
                                                                  FocusManager
                                                                      .instance
                                                                      .primaryFocus
                                                                      ?.unfocus();
                                                                },
                                                                child:
                                                                    MoodBoardPreviewCompWidget(),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    child: Flex(
                                                      direction: (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width >
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble())
                                                          ? Axis.horizontal
                                                          : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .grey4,
                                                              width: 0.5,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        10.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                FaIcon(
                                                                  FontAwesomeIcons
                                                                      .eye,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .grey2,
                                                                  size: () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 18.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 20.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 20.0;
                                                                    } else {
                                                                      return 22.0;
                                                                    }
                                                                  }(),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '47zgosbe' /* See in action */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).grey2,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 14.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 12.0;
                                                                              } else {
                                                                                return 14.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ]
                                                                  .divide(SizedBox(
                                                                      width:
                                                                          20.0))
                                                                  .addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0))
                                                                  .addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              20.0)),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6.0),
                                                            ),
                                                            child: Flex(
                                                              direction: Axis
                                                                  .horizontal,
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Stack(
                                                                  children: [
                                                                    Stack(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      children: [
                                                                        Container(
                                                                          width:
                                                                              43.0,
                                                                          height:
                                                                              43.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            shape:
                                                                                BoxShape.circle,
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          width:
                                                                              40.0,
                                                                          height:
                                                                              40.0,
                                                                          clipBehavior:
                                                                              Clip.antiAlias,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            shape:
                                                                                BoxShape.circle,
                                                                          ),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/Simona.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          30.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          Stack(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                43.0,
                                                                            height:
                                                                                43.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).white,
                                                                              shape: BoxShape.circle,
                                                                            ),
                                                                          ),
                                                                          Container(
                                                                            width:
                                                                                40.0,
                                                                            height:
                                                                                40.0,
                                                                            clipBehavior:
                                                                                Clip.antiAlias,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              shape: BoxShape.circle,
                                                                            ),
                                                                            child:
                                                                                Image.asset(
                                                                              'assets/images/Veronika.png',
                                                                              fit: BoxFit.cover,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          60.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          Stack(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                43.0,
                                                                            height:
                                                                                43.0,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: FlutterFlowTheme.of(context).white,
                                                                              shape: BoxShape.circle,
                                                                            ),
                                                                          ),
                                                                          Container(
                                                                            width:
                                                                                40.0,
                                                                            height:
                                                                                40.0,
                                                                            clipBehavior:
                                                                                Clip.antiAlias,
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              shape: BoxShape.circle,
                                                                            ),
                                                                            child:
                                                                                Image.asset(
                                                                              'assets/images/Andrew.png',
                                                                              fit: BoxFit.cover,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                Flexible(
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'juwkdefi' /* 50+ photo & video pros trust u... */,
                                                                    ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey3,
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 12.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 10.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 10.0;
                                                                            } else {
                                                                              return 12.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ].divide(true
                                                                  ? SizedBox(
                                                                      width:
                                                                          10.0)
                                                                  : SizedBox(
                                                                      height:
                                                                          10.0)),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble())
                                                          ? SizedBox(width: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 15.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 15.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 20.0;
                                                              } else {
                                                                return 50.0;
                                                              }
                                                            }())
                                                          : SizedBox(
                                                              height: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 15.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 15.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 20.0;
                                                              } else {
                                                                return 50.0;
                                                              }
                                                            }())),
                                                    ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: () {
                                                if (MediaQuery.sizeOf(context)
                                                        .width <=
                                                    FFAppConstants.MobileWidth
                                                        .toDouble()) {
                                                  return 20.0;
                                                } else if (MediaQuery.sizeOf(
                                                            context)
                                                        .width <=
                                                    FFAppConstants
                                                            .TabletPortraitWidth
                                                        .toDouble()) {
                                                  return 10.0;
                                                } else if (MediaQuery.sizeOf(
                                                            context)
                                                        .width <=
                                                    FFAppConstants
                                                            .TabletLandscapeWidth
                                                        .toDouble()) {
                                                  return 20.0;
                                                } else {
                                                  return 30.0;
                                                }
                                              }())),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            width: double.infinity,
                                            height: double.infinity,
                                            decoration: BoxDecoration(),
                                            alignment: AlignmentDirectional(
                                                valueOrDefault<double>(
                                                  MediaQuery.sizeOf(context)
                                                              .width >
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()
                                                      ? 1.0
                                                      : 0.0,
                                                  0.0,
                                                ),
                                                0.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Flexible(
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30.0),
                                                    child: Image.asset(
                                                      'assets/images/HomePage.png',
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  20.0, 0.0, 20.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'n8ecuamp' /* Everything you need to plan th... */,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: 350.0,
                                          decoration: BoxDecoration(),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'e7b7xvc2' /* From initial inspiration to fi... */,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w300,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .grey3,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w300,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <=
                                                FFAppConstants.MobileWidth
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
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 10.0, 0.0),
                                            child: Wrap(
                                              spacing:
                                                  MediaQuery.sizeOf(context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()
                                                      ? 30.0
                                                      : 50.0,
                                              runSpacing:
                                                  MediaQuery.sizeOf(context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()
                                                      ? 30.0
                                                      : 50.0,
                                              alignment: WrapAlignment.center,
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.center,
                                              direction: Axis.horizontal,
                                              runAlignment:
                                                  WrapAlignment.center,
                                              verticalDirection:
                                                  VerticalDirection.down,
                                              clipBehavior: Clip.none,
                                              children: [
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .grid_view,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'm5sol7av' /* Powerfull Moodboards */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '0mhyzbpn' /* Create detailed moodboards wit... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .people,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'durd9mro' /* Client Collaboration */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'y9l4pem4' /* Share moodboards with clients ... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .calendar_month_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ugk1ae99' /* Session Scheduling */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'df3mep7f' /* Assign dates to your moodboard... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .language_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'u29djrep' /* Multi-language Support */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'lz79l3mn' /* Fully localized for English, R... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .folder_special_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'loxoz6u7' /* Personal Gallery */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'h7y8hk6p' /* Build personal photo collectio... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 1.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Container(
                                                    width: 250.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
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
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            5.0,
                                                                            5.0,
                                                                            5.0,
                                                                            5.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .content_copy_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .main,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'khmdha17' /* Clone & Reuse */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'wpgm7i6l' /* Clone existing moodboards for ... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w300,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey3,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w300,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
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
                                                                        20.0))
                                                            .addToEnd(SizedBox(
                                                                height: 20.0)),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ]
                                          .divide(SizedBox(height: 30.0))
                                          .addToStart(SizedBox(height: 50.0))
                                          .addToEnd(SizedBox(height: 50.0)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Builder(
                                    builder: (context) {
                                      if (MediaQuery.sizeOf(context).width >=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.horizontal,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: Builder(
                                                    builder: (context) {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width >
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Flexible(
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/PhotoStudioSession.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      } else {
                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/PhotoStudioSession.png',
                                                                  fit: BoxFit
                                                                      .cover,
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
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Flexible(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          20.0,
                                                                          8.0,
                                                                          20.0,
                                                                          8.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'ie9orfb0' /* Visual Organization */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 10.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 12.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 13.0;
                                                                            } else {
                                                                              return 14.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'aj8sdefp' /* Flexible moodboards for Person... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '9aqyfbs5' /* Move beyond flat attachments. ... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'lpd80sg4' /* Photos, Links, Text, Comments */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'vol2pe26' /* Categorize as Personal or Bran... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '0tr1jb61' /* Search galleries by name and t... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                            ].divide(true
                                                ? SizedBox(width: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())
                                                : SizedBox(height: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())),
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 600.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.vertical,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lightYellow,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        20.0,
                                                                        8.0,
                                                                        20.0,
                                                                        8.0),
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'kk36et1r' /* Visual Organization */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            () {
                                                                          if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.MobileWidth
                                                                                  .toDouble()) {
                                                                            return 10.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletPortraitWidth
                                                                                  .toDouble()) {
                                                                            return 12.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                            return 13.0;
                                                                          } else {
                                                                            return 14.0;
                                                                          }
                                                                        }(),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Expanded(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    1.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  image:
                                                                      DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: Image
                                                                        .asset(
                                                                      'assets/images/PhotoStudioSession.png',
                                                                    ).image,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 10.0)),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'qxc3k5jv' /* Flexible moodboards for Person... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '6getrov2' /* Move beyond flat attachments. ... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'o7wi8wbo' /* Photos, Links, Text, Comments */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '4qe35w92' /* Categorize as Personal or Bran... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'tb4soa2l' /* Search galleries by name and t... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                            ].divide(false
                                                ? SizedBox(
                                                    width: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)
                                                : SizedBox(
                                                    height: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Builder(
                                    builder: (context) {
                                      if (MediaQuery.sizeOf(context).width >=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.horizontal,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Flexible(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          20.0,
                                                                          8.0,
                                                                          20.0,
                                                                          8.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'regz6e6a' /* Planning */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'mwl60d6g' /* Never miss a session */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'dpisim5j' /* Keep track of all your upcomin... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ixvsowyq' /* Versatile dual calendar view */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '8b8s3guw' /* One-tap moodboard access */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '06fz8l2d' /* Attach custom Policy & Conditi... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Flexible(
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          child: Image.asset(
                                                            'assets/images/CalendarHand.png',
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ].divide(true
                                                ? SizedBox(width: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())
                                                : SizedBox(height: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())),
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 650.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 700.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.vertical,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lightYellow,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        20.0,
                                                                        8.0,
                                                                        20.0,
                                                                        8.0),
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'a2zv9xit' /* Planning */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            () {
                                                                          if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.MobileWidth
                                                                                  .toDouble()) {
                                                                            return 10.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletPortraitWidth
                                                                                  .toDouble()) {
                                                                            return 12.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                            return 13.0;
                                                                          } else {
                                                                            return 14.0;
                                                                          }
                                                                        }(),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Expanded(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/CalendarHand.png',
                                                                width: 220.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 10.0)),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'u7o1dehf' /* Flexible moodboards for Person... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'bqbek10o' /* Keep track of all your upcomin... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'jx7ft5lq' /* Versatile dual calendar view */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '80pmssac' /* One-tap moodboard access */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'xyf5m2ge' /* Attach custom Policy & Conditi... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                            ].divide(false
                                                ? SizedBox(
                                                    width: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)
                                                : SizedBox(
                                                    height: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Builder(
                                    builder: (context) {
                                      if (MediaQuery.sizeOf(context).width >=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.horizontal,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: Builder(
                                                    builder: (context) {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width >
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Flexible(
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/PhotoPro.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      } else {
                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/PhotoPro.png',
                                                                  fit: BoxFit
                                                                      .cover,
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
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Flexible(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lightYellow,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          20.0,
                                                                          8.0,
                                                                          20.0,
                                                                          8.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      's72263y3' /* Seamless Sharing */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).grey2,
                                                                          fontSize:
                                                                              () {
                                                                            if (MediaQuery.sizeOf(context).width <=
                                                                                FFAppConstants.MobileWidth.toDouble()) {
                                                                              return 10.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                              return 12.0;
                                                                            } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                              return 13.0;
                                                                            } else {
                                                                              return 14.0;
                                                                            }
                                                                          }(),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'binrc96e' /* Frictionless client collaborat... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'clj2r7q2' /* Send your moodboards as instan... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '6ysjup2h' /* Instant web-link generation */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    't97rqgrt' /* Custom background styling */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'h5bnbtqb' /* Universal browser compatibilit... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                            ].divide(true
                                                ? SizedBox(width: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())
                                                : SizedBox(height: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width >
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 30.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width ==
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 15.0;
                                                    } else {
                                                      return 0.0;
                                                    }
                                                  }())),
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 550.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 600.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 350.0;
                                            } else {
                                              return 350.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.vertical,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lightYellow,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            6.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        20.0,
                                                                        8.0,
                                                                        20.0,
                                                                        8.0),
                                                                child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'bgjfrm39' /* Seamless Sharing */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            () {
                                                                          if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.MobileWidth
                                                                                  .toDouble()) {
                                                                            return 10.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletPortraitWidth
                                                                                  .toDouble()) {
                                                                            return 12.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                            return 13.0;
                                                                          } else {
                                                                            return 14.0;
                                                                          }
                                                                        }(),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Expanded(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    1.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  image:
                                                                      DecorationImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    image: Image
                                                                        .asset(
                                                                      'assets/images/PhotoPro.png',
                                                                    ).image,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 10.0)),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'l5aa173y' /* Frictionless client collaborat... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'o6d9p5by' /* Send your moodboards as instan... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey3,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    20.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'w6felrpn' /* Instant web-link generation */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '20mds13v' /* Custom background styling */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline_rounded,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  size: 14.0,
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '4lev31l0' /* Universal browser compatibilit... */,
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
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                        fontSize:
                                                                            14.0,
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
                                                              ].divide(SizedBox(
                                                                  width: 5.0)),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 30.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                            ].divide(false
                                                ? SizedBox(
                                                    width: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)
                                                : SizedBox(
                                                    height: MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()
                                                        ? 30.0
                                                        : 0.0)),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Builder(
                                    builder: (context) {
                                      if (MediaQuery.sizeOf(context).width >=
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 400.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 400.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 400.0;
                                            } else {
                                              return 450.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(
                                            color: Color(0xFF0F172A),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.horizontal,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          valueOrDefault<
                                                              double>(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()
                                                                ? 1.0
                                                                : 0.0,
                                                            0.0,
                                                          ),
                                                          0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '7cde33ll' /* Bring your work process to a n... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleLarge
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .white,
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 22.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 24.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 26.0;
                                                                      } else {
                                                                        return 28.0;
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
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'if37bmrq' /* Whether you’re shooting weddin... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF94A3B8),
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Flex(
                                                        direction:
                                                            Axis.horizontal,
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: InkWell(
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
                                                                // Launch Apple store
                                                                await launchURL(
                                                                    FFAppConstants
                                                                        .appleAppStoreURL);
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          10.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      FaIcon(
                                                                        FontAwesomeIcons
                                                                            .apple,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .white,
                                                                        size:
                                                                            () {
                                                                          if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.MobileWidth
                                                                                  .toDouble()) {
                                                                            return 22.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletPortraitWidth
                                                                                  .toDouble()) {
                                                                            return 22.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                            return 22.0;
                                                                          } else {
                                                                            return 24.0;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '8c0q79g7' /* Download on the */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w300,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).white,
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else {
                                                                                      return 14.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w300,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '46temsfo' /* App Store */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w500,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).white,
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else {
                                                                                      return 14.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else {
                                                                        return 15.0;
                                                                      }
                                                                    }())).addToStart(
                                                                        SizedBox(width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else {
                                                                        return 20.0;
                                                                      }
                                                                    }())).addToEnd(
                                                                        SizedBox(width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else {
                                                                        return 20.0;
                                                                      }
                                                                    }())),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Flexible(
                                                            child:
                                                                GestureDetector(
                                                              onTapDown:
                                                                  (details) async {
                                                                // Launch Google Store
                                                                await launchURL(
                                                                    FFAppConstants
                                                                        .googleAppStoreURL);
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .main,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          10.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      FaIcon(
                                                                        FontAwesomeIcons
                                                                            .google,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .white,
                                                                        size:
                                                                            () {
                                                                          if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.MobileWidth
                                                                                  .toDouble()) {
                                                                            return 22.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletPortraitWidth
                                                                                  .toDouble()) {
                                                                            return 22.0;
                                                                          } else if (MediaQuery.sizeOf(context).width <=
                                                                              FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                            return 22.0;
                                                                          } else {
                                                                            return 24.0;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'frp4h9x3' /* GET IT ON */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w300,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).white,
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else {
                                                                                      return 14.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w300,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '46smrj9p' /* Google Play */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w500,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).white,
                                                                                  fontSize: () {
                                                                                    if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                      return 12.0;
                                                                                    } else {
                                                                                      return 14.0;
                                                                                    }
                                                                                  }(),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else {
                                                                        return 15.0;
                                                                      }
                                                                    }())).addToStart(
                                                                        SizedBox(width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else {
                                                                        return 20.0;
                                                                      }
                                                                    }())).addToEnd(
                                                                        SizedBox(width:
                                                                            () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 15.0;
                                                                      } else {
                                                                        return 20.0;
                                                                      }
                                                                    }())),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(true
                                                            ? SizedBox(
                                                                width: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 20.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 30.0;
                                                                } else {
                                                                  return 50.0;
                                                                }
                                                              }())
                                                            : SizedBox(
                                                                height: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 20.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 30.0;
                                                                } else {
                                                                  return 50.0;
                                                                }
                                                              }())),
                                                      ),
                                                      Flex(
                                                        direction:
                                                            Axis.horizontal,
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'te8mcj51' /* PHOTOGRAPHY */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'jl6fw8xn' /* VIDEOGRAPHY */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '29mlrcas' /* PLANNING */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(true
                                                            ? SizedBox(
                                                                width: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else {
                                                                  return 20.0;
                                                                }
                                                              }())
                                                            : SizedBox(
                                                                height: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else {
                                                                  return 20.0;
                                                                }
                                                              }())),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: () {
                                                      if (MediaQuery.sizeOf(
                                                                  context)
                                                              .width <
                                                          FFAppConstants
                                                                  .MobileWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletPortraitWidth
                                                              .toDouble()) {
                                                        return 10.0;
                                                      } else if (MediaQuery
                                                                  .sizeOf(
                                                                      context)
                                                              .width <
                                                          FFAppConstants
                                                                  .TabletLandscapeWidth
                                                              .toDouble()) {
                                                        return 20.0;
                                                      } else {
                                                        return 40.0;
                                                      }
                                                    }())),
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Flexible(
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          child: Image.asset(
                                                            'assets/images/Professionals.png',
                                                            width: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else {
                                                                return 360.0;
                                                              }
                                                            }(),
                                                            height: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else {
                                                                return 360.0;
                                                              }
                                                            }(),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ]
                                                .divide(true
                                                    ? SizedBox(width: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 30.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 15.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }())
                                                    : SizedBox(height: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 30.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 15.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }()))
                                                .addToStart(true
                                                    ? SizedBox(width: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 50.0;
                                                        }
                                                      }())
                                                    : SizedBox(height: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 50.0;
                                                        }
                                                      }())),
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          width: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 355.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 460.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 748.0;
                                            } else {
                                              return 1000.0;
                                            }
                                          }(),
                                          height: () {
                                            if (MediaQuery.sizeOf(context)
                                                    .width <
                                                FFAppConstants.MobileWidth
                                                    .toDouble()) {
                                              return 680.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletPortraitWidth
                                                    .toDouble()) {
                                              return 680.0;
                                            } else if (MediaQuery.sizeOf(
                                                        context)
                                                    .width <
                                                FFAppConstants
                                                        .TabletLandscapeWidth
                                                    .toDouble()) {
                                              return 400.0;
                                            } else {
                                              return 450.0;
                                            }
                                          }(),
                                          decoration: BoxDecoration(
                                            color: Color(0xFF0F172A),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Flex(
                                            direction: Axis.vertical,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Flexible(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Flexible(
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          20.0,
                                                                          0.0,
                                                                          20.0,
                                                                          0.0),
                                                              child: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'a3f7v73b' /* Bring your work process to a n... */,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .white,
                                                                      fontSize:
                                                                          () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 22.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 24.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 26.0;
                                                                        } else {
                                                                          return 28.0;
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
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Flexible(
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          child: Image.asset(
                                                            'assets/images/Professionals.png',
                                                            width: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else {
                                                                return 360.0;
                                                              }
                                                            }(),
                                                            height: () {
                                                              if (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .MobileWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else if (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width <
                                                                  FFAppConstants
                                                                          .TabletLandscapeWidth
                                                                      .toDouble()) {
                                                                return 300.0;
                                                              } else {
                                                                return 360.0;
                                                              }
                                                            }(),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 15.0)),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(),
                                                alignment: AlignmentDirectional(
                                                    valueOrDefault<double>(
                                                      MediaQuery.sizeOf(context)
                                                                  .width >
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()
                                                          ? 1.0
                                                          : 0.0,
                                                      0.0,
                                                    ),
                                                    0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        20.0,
                                                                        0.0,
                                                                        20.0,
                                                                        0.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                't52ct9od' /* Whether you’re shooting weddin... */,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w300,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF94A3B8),
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 16.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Flex(
                                                      direction:
                                                          Axis.horizontal,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Flexible(
                                                          child: InkWell(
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
                                                              // Launch Apple Store
                                                              await launchURL(
                                                                  FFAppConstants
                                                                      .appleAppStoreURL);
                                                            },
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .main,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    FaIcon(
                                                                      FontAwesomeIcons
                                                                          .apple,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .white,
                                                                      size: () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 22.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 22.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 22.0;
                                                                        } else {
                                                                          return 24.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'm4du8evj' /* Download on the */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w300,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w300,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'fjbowjfi' /* App Store */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ].divide(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else {
                                                                      return 15.0;
                                                                    }
                                                                  }())).addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else {
                                                                      return 20.0;
                                                                    }
                                                                  }())).addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else {
                                                                      return 20.0;
                                                                    }
                                                                  }())),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: InkWell(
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
                                                              // Launch Google Store
                                                              await launchURL(
                                                                  FFAppConstants
                                                                      .googleAppStoreURL);
                                                            },
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .main,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    FaIcon(
                                                                      FontAwesomeIcons
                                                                          .google,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .white,
                                                                      size: () {
                                                                        if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.MobileWidth
                                                                                .toDouble()) {
                                                                          return 22.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletPortraitWidth
                                                                                .toDouble()) {
                                                                          return 22.0;
                                                                        } else if (MediaQuery.sizeOf(context).width <=
                                                                            FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                          return 22.0;
                                                                        } else {
                                                                          return 24.0;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '7yklssv2' /* GET IT ON */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w300,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w300,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'yw257x6t' /* Google Play */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                    return 12.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ].divide(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else {
                                                                      return 15.0;
                                                                    }
                                                                  }())).addToStart(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else {
                                                                      return 20.0;
                                                                    }
                                                                  }())).addToEnd(
                                                                      SizedBox(
                                                                          width:
                                                                              () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.MobileWidth
                                                                            .toDouble()) {
                                                                      return 10.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletLandscapeWidth
                                                                            .toDouble()) {
                                                                      return 15.0;
                                                                    } else {
                                                                      return 20.0;
                                                                    }
                                                                  }())),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ]
                                                          .divide(true
                                                              ? SizedBox(
                                                                  width: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .MobileWidth
                                                                          .toDouble()) {
                                                                    return 10.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()) {
                                                                    return 20.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .TabletLandscapeWidth
                                                                          .toDouble()) {
                                                                    return 30.0;
                                                                  } else {
                                                                    return 50.0;
                                                                  }
                                                                }())
                                                              : SizedBox(
                                                                  height: () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .MobileWidth
                                                                          .toDouble()) {
                                                                    return 10.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()) {
                                                                    return 20.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      FFAppConstants
                                                                              .TabletLandscapeWidth
                                                                          .toDouble()) {
                                                                    return 30.0;
                                                                  } else {
                                                                    return 50.0;
                                                                  }
                                                                }()))
                                                          .addToStart(true
                                                              ? SizedBox(
                                                                  width: 20.0)
                                                              : SizedBox(
                                                                  height: 20.0))
                                                          .addToEnd(true
                                                              ? SizedBox(
                                                                  width: 20.0)
                                                              : SizedBox(
                                                                  height:
                                                                      20.0)),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  20.0,
                                                                  0.0,
                                                                  20.0,
                                                                  0.0),
                                                      child: Flex(
                                                        direction:
                                                            Axis.horizontal,
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'nz96se82' /* PHOTOGRAPHY */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'puuq3088' /* VIDEOGRAPHY */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Flexible(
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0xFF1E293B),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        10.0,
                                                                        10.0,
                                                                        10.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '1y1qr3tu' /* PLANNING */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).white,
                                                                            fontSize:
                                                                                () {
                                                                              if (MediaQuery.sizeOf(context).width <= FFAppConstants.MobileWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletPortraitWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else if (MediaQuery.sizeOf(context).width <= FFAppConstants.TabletLandscapeWidth.toDouble()) {
                                                                                return 8.0;
                                                                              } else {
                                                                                return 10.0;
                                                                              }
                                                                            }(),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(true
                                                            ? SizedBox(
                                                                width: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else {
                                                                  return 20.0;
                                                                }
                                                              }())
                                                            : SizedBox(
                                                                height: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 10.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else {
                                                                  return 20.0;
                                                                }
                                                              }())),
                                                      ),
                                                    ),
                                                  ].divide(SizedBox(height: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width <
                                                        FFAppConstants
                                                                .MobileWidth
                                                            .toDouble()) {
                                                      return 25.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 25.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <
                                                        FFAppConstants
                                                                .TabletLandscapeWidth
                                                            .toDouble()) {
                                                      return 20.0;
                                                    } else {
                                                      return 40.0;
                                                    }
                                                  }())),
                                                ),
                                              ),
                                            ]
                                                .divide(false
                                                    ? SizedBox(width: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 10.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 10.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }())
                                                    : SizedBox(height: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 10.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 10.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }()))
                                                .addToStart(false
                                                    ? SizedBox(width: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 20.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }())
                                                    : SizedBox(height: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 20.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 0.0;
                                                        }
                                                      }()))
                                                .addToEnd(false
                                                    ? SizedBox(width: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 20.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 30.0;
                                                        }
                                                      }())
                                                    : SizedBox(height: () {
                                                        if (MediaQuery.sizeOf(
                                                                    context)
                                                                .width >
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 20.0;
                                                        } else if (MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width ==
                                                            FFAppConstants
                                                                    .TabletPortraitWidth
                                                                .toDouble()) {
                                                          return 35.0;
                                                        } else {
                                                          return 30.0;
                                                        }
                                                      }())),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Builder(
                                    builder: (context) {
                                      if (MediaQuery.sizeOf(context).width >
                                          FFAppConstants.TabletPortraitWidth
                                              .toDouble()) {
                                        return Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey4,
                                              width: 0.5,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Container(
                                                  width: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width <=
                                                        FFAppConstants
                                                                .MobileWidth
                                                            .toDouble()) {
                                                      return 355.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <=
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 600.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <=
                                                        FFAppConstants
                                                                .TabletLandscapeWidth
                                                            .toDouble()) {
                                                      return 900.0;
                                                    } else {
                                                      return 1000.0;
                                                    }
                                                  }(),
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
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
                                                          await launchURL(
                                                              FFAppConstants
                                                                  .MainAppUrl);
                                                        },
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              width: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 20.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 25.0;
                                                                } else {
                                                                  return 30.0;
                                                                }
                                                              }(),
                                                              height: () {
                                                                if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .MobileWidth
                                                                        .toDouble()) {
                                                                  return 15.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletPortraitWidth
                                                                        .toDouble()) {
                                                                  return 20.0;
                                                                } else if (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    FFAppConstants
                                                                            .TabletLandscapeWidth
                                                                        .toDouble()) {
                                                                  return 25.0;
                                                                } else {
                                                                  return 30.0;
                                                                }
                                                              }(),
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
                                                                'ujcim2nx' /* Moodpic */,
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
                                                                    fontSize:
                                                                        () {
                                                                      if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.MobileWidth
                                                                              .toDouble()) {
                                                                        return 10.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()) {
                                                                        return 12.0;
                                                                      } else if (MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletLandscapeWidth
                                                                              .toDouble()) {
                                                                        return 14.0;
                                                                      } else {
                                                                        return 16.0;
                                                                      }
                                                                    }(),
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
                                                          ].divide(SizedBox(
                                                              width: 15.0)),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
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
                                                              size: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()
                                                                  ? 18.0
                                                                  : 22.0,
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
                                                              size: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()
                                                                  ? 18.0
                                                                  : 22.0,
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
                                                              await launchURL(
                                                                  FFAppConstants
                                                                      .EmailUrl);
                                                            },
                                                            child: Icon(
                                                              Icons
                                                                  .mail_outline_rounded,
                                                              color: Color(
                                                                  0xFF5F6368),
                                                              size: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <=
                                                                      FFAppConstants
                                                                              .TabletPortraitWidth
                                                                          .toDouble()
                                                                  ? 18.0
                                                                  : 22.0,
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 20.0)),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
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
                                                                    '81ezizee' /* Privacy Policy */,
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
                                                              ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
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
                                                                    'ikz6cl6j' /* Terms and Conditions */,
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
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 20.0, 0.0),
                                                child: Container(
                                                  width: () {
                                                    if (MediaQuery.sizeOf(
                                                                context)
                                                            .width <=
                                                        FFAppConstants
                                                                .MobileWidth
                                                            .toDouble()) {
                                                      return 355.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <=
                                                        FFAppConstants
                                                                .TabletPortraitWidth
                                                            .toDouble()) {
                                                      return 600.0;
                                                    } else if (MediaQuery
                                                                .sizeOf(context)
                                                            .width <=
                                                        FFAppConstants
                                                                .TabletLandscapeWidth
                                                            .toDouble()) {
                                                      return 900.0;
                                                    } else {
                                                      return 1000.0;
                                                    }
                                                  }(),
                                                  decoration: BoxDecoration(),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Text(
                                                            FFAppConstants
                                                                .YearsReserved,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF5F6368),
                                                                  fontSize: MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()
                                                                      ? 10.0
                                                                      : 12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '9fvsfixx' /* All rights reserved. */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .grey2,
                                                                  fontSize: MediaQuery.sizeOf(context)
                                                                              .width <=
                                                                          FFAppConstants.TabletPortraitWidth
                                                                              .toDouble()
                                                                      ? 10.0
                                                                      : 12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ]
                                                .divide(SizedBox(height: 15.0))
                                                .addToStart(
                                                    SizedBox(height: 50.0))
                                                .addToEnd(
                                                    SizedBox(height: 50.0)),
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey4,
                                              width: 0.5,
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  // Home Page
                                                  await launchURL(FFAppConstants
                                                      .MainAppUrl);
                                                },
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 30.0,
                                                      height: 30.0,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.cover,
                                                          image: Image.asset(
                                                            'assets/images/MainLogo.png',
                                                          ).image,
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        '7ut9crls' /* Moodpic */,
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                                fontSize: 12.0,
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
                                                  ].divide(
                                                      SizedBox(width: 10.0)),
                                                ),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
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
                                                      // Privacy

                                                      context.goNamed(
                                                        PrivacyWidget.routeName,
                                                        extra: <String,
                                                            dynamic>{
                                                          '__transition_info__':
                                                              TransitionInfo(
                                                            hasTransition: true,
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
                                                        'zam36md5' /* Privacy Policy */,
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .grey2,
                                                                fontSize: MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()
                                                                    ? 10.0
                                                                    : 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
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
                                                      // Terms

                                                      context.goNamed(
                                                        TermsWidget.routeName,
                                                        extra: <String,
                                                            dynamic>{
                                                          '__transition_info__':
                                                              TransitionInfo(
                                                            hasTransition: true,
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
                                                        '0jvg94yk' /* Terms and Conditions */,
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .grey2,
                                                                fontSize: MediaQuery.sizeOf(context)
                                                                            .width <=
                                                                        FFAppConstants.TabletPortraitWidth
                                                                            .toDouble()
                                                                    ? 10.0
                                                                    : 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                              Divider(
                                                thickness: 0.3,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .grey4,
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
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
                                                      // Instagram
                                                      await launchURL(
                                                          FFAppConstants
                                                              .InstagramUrl);
                                                    },
                                                    child: FaIcon(
                                                      FontAwesomeIcons
                                                          .instagram,
                                                      color: Color(0xFF5F6368),
                                                      size: MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()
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
                                                    onTap: () async {
                                                      // Pinterest
                                                      await launchURL(
                                                          FFAppConstants
                                                              .PinterestUrl);
                                                    },
                                                    child: FaIcon(
                                                      FontAwesomeIcons
                                                          .pinterestP,
                                                      color: Color(0xFF5F6368),
                                                      size: MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()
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
                                                    onTap: () async {
                                                      await launchURL(
                                                          FFAppConstants
                                                              .EmailUrl);
                                                    },
                                                    child: Icon(
                                                      Icons
                                                          .mail_outline_rounded,
                                                      color: Color(0xFF5F6368),
                                                      size: MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <=
                                                              FFAppConstants
                                                                      .TabletPortraitWidth
                                                                  .toDouble()
                                                          ? 18.0
                                                          : 22.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 20.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    FFAppConstants
                                                        .YearsReserved,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color:
                                                              Color(0xFF5F6368),
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <=
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()
                                                              ? 10.0
                                                              : 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'nft8qxcl' /* All rights reserved. */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey2,
                                                          fontSize: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <=
                                                                  FFAppConstants
                                                                          .TabletPortraitWidth
                                                                      .toDouble()
                                                              ? 10.0
                                                              : 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ]
                                                .divide(SizedBox(height: 10.0))
                                                .addToStart(
                                                    SizedBox(height: 10.0))
                                                .addToEnd(
                                                    SizedBox(height: 20.0)),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 20.0)),
                        ),
                      ),
                    ),
                  ),
                ]
                    .divide(SizedBox(height: 30.0))
                    .addToStart(SizedBox(height: 10.0)),
              ),
            ),
          ),
        ));
  }
}
