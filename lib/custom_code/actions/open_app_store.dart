// Automatic FlutterFlow imports
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:url_launcher/url_launcher.dart';

/// This is simple action to open app store url depends on os.
Future openAppStore(
  String iosAppStoreUrl,
  String androidPlayStoreUrl,
) async {
  String url;

  // Detect platform and choose URL
  if (kIsWeb) {
    // For web, default to iOS App Store
    url = iosAppStoreUrl;
  } else if (Platform.isIOS) {
    url = iosAppStoreUrl;
  } else if (Platform.isAndroid) {
    url = androidPlayStoreUrl;
  } else {
    url = iosAppStoreUrl; // Default fallback
  }

  // Open the URL
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
