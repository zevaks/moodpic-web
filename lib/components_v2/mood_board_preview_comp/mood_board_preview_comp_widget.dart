import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_youtube_player.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mood_board_preview_comp_model.dart';
export 'mood_board_preview_comp_model.dart';

class MoodBoardPreviewCompWidget extends StatefulWidget {
  const MoodBoardPreviewCompWidget({super.key});

  @override
  State<MoodBoardPreviewCompWidget> createState() =>
      _MoodBoardPreviewCompWidgetState();
}

class _MoodBoardPreviewCompWidgetState
    extends State<MoodBoardPreviewCompWidget> {
  late MoodBoardPreviewCompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MoodBoardPreviewCompModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: () {
          if (MediaQuery.sizeOf(context).width <
              FFAppConstants.MobileWidth.toDouble()) {
            return 390.0;
          } else if (MediaQuery.sizeOf(context).width <
              FFAppConstants.TabletPortraitWidth.toDouble()) {
            return 450.0;
          } else if (MediaQuery.sizeOf(context).width <
              FFAppConstants.TabletLandscapeWidth.toDouble()) {
            return 600.0;
          } else {
            return 800.0;
          }
        }(),
        decoration: BoxDecoration(
          color: Color(0xFFF4F4F4),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
              valueOrDefault<double>(
                FFAppConstants.LeftPadding.toDouble(),
                0.0,
              ),
              0.0,
              valueOrDefault<double>(
                FFAppConstants.RightPadding.toDouble(),
                0.0,
              ),
              0.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Text(
                      FFLocalizations.of(context).getText(
                        'ed6pa99x' /* Moodboard preview */,
                      ),
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            fontSize: () {
                              if (MediaQuery.sizeOf(context).width <
                                  FFAppConstants.MobileWidth.toDouble()) {
                                return 14.0;
                              } else if (MediaQuery.sizeOf(context).width <
                                  FFAppConstants.TabletLandscapeWidth
                                      .toDouble()) {
                                return 16.0;
                              } else {
                                return 18.0;
                              }
                            }(),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close_rounded,
                      color: Color(0xFFBDBDBD),
                      size: 22.0,
                    ),
                  ),
                ],
              ),
              Flexible(
                child: FlutterFlowYoutubePlayer(
                  url: 'https://youtu.be/ttp8DoMqCoU',
                  autoPlay: false,
                  looping: true,
                  mute: true,
                  showControls: true,
                  showFullScreen: false,
                  pauseOnNavigate: false,
                  strictRelatedVideos: true,
                ),
              ),
            ]
                .divide(SizedBox(height: 20.0))
                .addToStart(SizedBox(height: 10.0))
                .addToEnd(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
