import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'privacy_copy_model.dart';
export 'privacy_copy_model.dart';

class PrivacyCopyWidget extends StatefulWidget {
  const PrivacyCopyWidget({super.key});

  static String routeName = 'PrivacyCopy';
  static String routePath = '/archived-copy-moodpic-privacy-policy';

  @override
  State<PrivacyCopyWidget> createState() => _PrivacyCopyWidgetState();
}

class _PrivacyCopyWidgetState extends State<PrivacyCopyWidget>
    with TickerProviderStateMixin {
  late PrivacyCopyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrivacyCopyModel());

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
        title: 'PrivacyCopy',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).background,
            body: SafeArea(
              top: true,
              child: Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).white,
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Builder(
                  builder: (context) {
                    if (false) {
                      return Container(
                        width: 50.0,
                        height: 50.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).white,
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
                            alignment: AlignmentDirectional(-1.03, -0.83),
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
                            alignment: AlignmentDirectional(-1.0, 0.0),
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
                            alignment: AlignmentDirectional(0.99, -0.45),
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
                            alignment: AlignmentDirectional(1.11, 0.7),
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
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 30.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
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
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        valueOrDefault<double>(
                                          MediaQuery.sizeOf(context).width <
                                                  768.0
                                              ? FFAppConstants.LeftPadding
                                                  .toDouble()
                                              : 0.0,
                                          0.0,
                                        ),
                                        0.0,
                                        valueOrDefault<double>(
                                          MediaQuery.sizeOf(context).width <
                                                  768.0
                                              ? FFAppConstants.RightPadding
                                                  .toDouble()
                                              : 0.0,
                                          0.0,
                                        ),
                                        0.0),
                                    child: SingleChildScrollView(
                                      primary: false,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          StickyHeader(
                                            overlapHeaders: false,
                                            header: Container(
                                              width: double.infinity,
                                              height: 50.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .white,
                                              ),
                                              alignment: AlignmentDirectional(
                                                  -1.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/MainLogo.png',
                                                          width: 50.0,
                                                          height: 50.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Text(
                                                        FFAppConstants.AppName,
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
                                                              fontSize: 28.0,
                                                              letterSpacing:
                                                                  0.0,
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
                                                    ].divide(
                                                        SizedBox(width: 16.0)),
                                                  ),
                                                  if (responsiveVisibility(
                                                    context: context,
                                                    phone: false,
                                                  ))
                                                    Row(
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
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            // To home

                                                            context.goNamed(
                                                              MoodpicWidget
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
                                                              '9k9xd2ta' /* Главная */,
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
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            // Open Moodboard Example
                                                            await launchURL(
                                                                'https://moodpic.app/moodboard/8241c84c-aac5-4024-b51a-885c1913fb0c');
                                                          },
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '61ldhhsq' /* Мудборд демо */,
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
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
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
                                                                  'ckit3gzr' /* Скачать */,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                      ].divide(SizedBox(
                                                          width: 45.0)),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        '7udx7idq' /* Политика конфиденциальности */,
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
                                                  ],
                                                ),
                                                Expanded(
                                                  child: MarkdownBody(
                                                    data:
                                                        '''Privacy Policy\n\nEffective Date: 20.7.2025\n\nThank you for using Moodpic.app (“we”, “us”, “our”). This Privacy Policy explains how we collect, use, disclose and protect your information when you use our mobile application (the “Application”) and our website (the “Site”). Please read this Privacy Policy carefully. If you do not agree to the terms of this Privacy Policy, please do not use the Application or the Site.\n\nWe are located in the Czech Republic and this policy is developed in accordance with the General Data Protection Regulation (GDPR) of the European Union. As our services are available worldwide and support multiple languages, we also take into account other relevant data protection regulations where applicable.\n\n1. Data Controller\n\nThe controller of your personal data is Evgeniya Kobzeva, a freelance photographer based in the Czech Republic.\n\nContact email: info@moodpic.app\n\n2. Information we collect\n\nWe may collect information about you in a variety of ways. Information we may collect includes:\na) Personal data you provide to us\n\nAccount information: When you register for an account, we may collect your username, email address, and password (in encrypted form). This data is necessary to create and manage your user account.\n\nUser content: We collect photos, photo shoot information, captions, and other content that you post on the service (“User Content”). This content is collected for the purpose of providing and displaying the MoodPic functionality.\n\nCommunications: If you contact us directly (e.g. via support email), we may receive additional information about you, such as your name, email address, the contents of the message and/or attachments you may send us, and any other information you choose to provide. We use this information to respond to your inquiries and provide customer support.\n\nPayment information: If you make purchases in the Application (e.g. subscriptions or in-app purchases), payments are processed by a third party, namely the Apple App Store, Google Play Store, Stripe. We do not collect or store your full payment details (such as credit card numbers) ourselves. We may receive limited transaction information from Stripe, such as the purchase date, amount, and confirmation of successful payment, for the purposes of managing your subscriptions and for accounting purposes.\n\nb) Automatically collected data\n\nUsage data: We automatically collect information about your activity on our services, such as the features you use and the actions you take (e.g. time spent in the app, number of posts created, screens visited, interactions with AI features). This data is collected to understand how our services are used and to continually improve them.\n\nDevice and log information (Log Data): We collect information from your device log files, including device type (e.g. manufacturer and model), operating system, unique device identifiers, IP address, language settings. For the Web, we collect browser type and pages visited. This data helps us ensure compatibility, troubleshoot technical issues and improve performance.\n\nCookies and similar technologies (Web only): We use cookies and similar tracking technologies on our Web to monitor the activity on our pages and store certain information. These technologies help us analyze trends, administer the website, track users\' movements and gather demographic information. You can set your browser to refuse all cookies or to notify you when a cookie is being sent. Please note that if you do not accept cookies, some parts of our Web may not function properly.\n\nc) Third-Party Data\n\nData from App Stores: App stores such as the Apple App Store and Google Play Store may collect data related to your installation, usage, and in-app purchases (e.g. purchase history, subscription status, error messages). These platforms process the data in accordance with their own privacy policies.\n\n3. How we use your information\n\nWe use the information we collect for various purposes, including:\n\nProviding, operating, and maintaining our services: This includes making the App and Web features available, managing your account, and displaying your User Content.\n\nImproving, personalizing, and expanding our services: We analyze usage data to understand how users interact with our app and to optimize the design, features, and user experience based on this.\n\nUnderstanding and analyzing how you use our services: This helps us identify popular features, weaknesses, and potential areas for innovation.\n\nCommunicating with you: Directly or through our partners (for technical support), including providing customer service, sending updates, and other information related to the service (e.g. notifications of new features, changes to terms).\n\nProcessing your transactions: To manage your purchases and subscriptions through the Apple App Store, Google Play Store, Stripe.\n\nFor legal compliance purposes: Including enforcing our Terms of Service or other legal rights, and complying with applicable laws and regulations.\n\nUse of AI technology: We use artificial intelligence to analyze the text of your sentiment recordings to provide personalized statistics or recommendations, or to improve app features (e.g., smart text suggestions). Your data will not be used to train third-party AI models without your explicit consent, unless it is strictly necessary to provide a specific feature and is expressly stated in our Terms of Service.\n\n4. Sharing your information\n\nWe do not sell your personal data. We may share the information we collect about you in certain situations:\n\nService providers: We may share your information with third-party vendors and service providers who perform services for us or on our behalf. These include, for example:\n\nCloud hosting services: For example, Google Cloud Platform or similar, where Application and Web data is stored.\n\nAnalytics services: For example, Google Analytics/Firebase Analytics to track Application and Web usage, Crashlytics/Sentry for error reporting and stability improvements.\n\nPayment gateway: Apple App Store, Google Play Store, Stripe. to process payments.\n\nAI service providers: If we use external AI APIs (e.g. for natural language processing), the data necessary for the service may be transferred to these providers.\n\nThese providers are contractually obligated to protect your data and use it exclusively to provide services to us.\n\nTo comply with law or to protect rights: We may disclose your information if required to do so by law or in the good faith belief that such action is necessary to comply with a legal obligation, protect our rights or property, or act in urgent circumstances to protect the personal safety of users of the Application or the public.\n\nWith your consent: We may disclose your personal information for any other purpose with your express consent.\n\n5. Data storage and international transfers\n\nYour information, including personal data, may be transferred to — and stored on — computers located outside of your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from your jurisdiction.\n\nAs a data controller based in the Czech Republic (European Union), we will take all steps reasonably necessary to ensure that your data is treated securely and in accordance with this Privacy Policy and the GDPR.\n\nFor data transfers outside the European Union (e.g. to the United States, where many of our service providers such as Google, Apple, Stripe are based), we ensure that such transfers are made on the basis of adequate safeguards, such as Standard Contractual Clauses (SCC) approved by the European Commission or other mechanisms in force approved by the GDPR. In this way, we ensure that your data is protected even in countries outside the EU at a level consistent with the GDPR.\n\n6. Your data protection rights (GDPR)\n\nIf you are a resident of the European Economic Area (EEA) or the United Kingdom, you have the following rights under the GDPR and applicable national laws:\n\nRight of access: You have the right to obtain confirmation as to whether personal data concerning you is being processed and, if so, to access that data and other information.\n\nRight to rectification: You have the right to have inaccurate personal data concerning you rectified without undue delay.\n\nRight to erasure (“right to be forgotten”): You have the right to have personal data concerning you erased without undue delay where certain conditions are met (e.g. the data is no longer necessary for the purposes for which it was collected).\n\nRight to restriction of processing: You have the right to have the processing of your data restricted where certain conditions are met (e.g. you contest the accuracy of the data).\n\nRight to object: You have the right to object to the processing of your personal data where the processing is based on legitimate interests or for direct marketing purposes.\n\nRight to data portability: You have the right to receive personal data concerning you in a structured, commonly used and machine-readable format and to transmit it to another controller, if the processing is based on consent or a contract and is carried out by automated means.\n\nRight to withdraw consent: You have the right to withdraw your consent to the processing of personal data at any time, if the processing is based on your consent. Withdrawal of consent does not affect the lawfulness of processing based on consent before its withdrawal.\n\nHow to exercise your rights: You can exercise these rights by contacting us at info@moodpic.app. We will process your request in accordance with the GDPR and other applicable laws. We may ask you to prove your identity before we can fulfill your request.\n\nIf you have concerns about our processing of your personal data, you have the right to lodge a complaint with the supervisory authority in your country of residence in the EEA/UK. For the Czech Republic, this is the Office for Personal Data Protection (ÚOOÚ).\n\n7. Data security\nWe have implemented administrative, technical and physical security measures to help protect your personal information. These include:\n\nEncryption: We use encryption of data both at rest and in transit (e.g. SSL/TLS for communications).\n\nPseudonymization/Anonymization: Where possible and appropriate, we use pseudonymized or anonymized data for analytical purposes.\n\nAccess Control: We limit access to your personal data to only those employees or contractors who need to know it to perform their jobs.\n\nSecure Servers: Our services are hosted on secure cloud platforms that meet high security standards.\n\nRoutine Backups: We regularly back up data to prevent loss.\n\nWhile we have taken reasonable steps to protect the personal information you provide to us, please be aware that no security measures are perfect or impenetrable.\n\n8. Children\'s privacy\n\nOur Service is not directed to individuals under the age of 16 (“Children”). We do not knowingly collect personal identification information from children under the age of 16. If you are a parent or guardian and you are aware that your child has provided us with personal information, please contact us. If we discover that we have collected personal information from children without verification of parental consent, we will take steps to remove that information from our servers.\n\n9. Changes to this Privacy Policy\n\nWe may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the “Effective Date” at the top. You are advised to review this Privacy Policy periodically for changes. Changes to this Privacy Policy are effective when they are posted on this page.\n\n10. Contact us\n\nIf you have any questions regarding this Privacy Policy, please contact us at: info@moodpic.app''',
                                                    selectable: false,
                                                    onTapLink: (_, url, __) =>
                                                        launchURL(url!),
                                                  ),
                                                ),
                                              ]
                                                  .divide(
                                                      SizedBox(height: 20.0))
                                                  .addToStart(
                                                      SizedBox(height: 10.0))
                                                  .addToEnd(
                                                      SizedBox(height: 10.0)),
                                            ),
                                          ),
                                        ]
                                            .divide(SizedBox(height: 10.0))
                                            .addToStart(SizedBox(height: 10.0))
                                            .addToEnd(SizedBox(height: 20.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional(0.0, 1.0),
                            child: Container(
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
                                    RichText(
                                      textScaler:
                                          MediaQuery.of(context).textScaler,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'ecbtzhgb' /* © */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          TextSpan(
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'bbo1t924' /* 2025  */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          TextSpan(
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              '7nfjyyyh' /* Все права защищены  */,
                                            ),
                                            style: TextStyle(),
                                          ),
                                          TextSpan(
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              '8nglzw2g' /* Moodpic */,
                                            ),
                                            style: TextStyle(),
                                            mouseCursor:
                                                SystemMouseCursors.click,
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () async {
                                                // Open url
                                                await launchURL(
                                                    'https://www.instagram.com/evakobz/');
                                              },
                                          ),
                                          TextSpan(
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              '5zwdhntl' /* ® */,
                                            ),
                                            style: TextStyle(),
                                          )
                                        ],
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize:
                                                  MediaQuery.sizeOf(context)
                                                              .width >
                                                          768.0
                                                      ? 14.0
                                                      : 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ],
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
        ));
  }
}
