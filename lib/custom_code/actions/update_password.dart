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

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:web/web.dart' as web;

Future<bool> updatePassword(
  String newPassword,
) async {
  // Update user's password using confirmation URL from current page URL
  print('=== updatePassword function started ===');
  print('New password length: ${newPassword.length}');

  try {
    // Get the current Supabase client
    final supabase = SupaFlow.client;
    print('Supabase client obtained: ${supabase != null}');

    // Get token hash from current page URL parameters
    final currentUrl = web.window.location.href;
    final currentUri = Uri.parse(currentUrl);
    final tokenHash = currentUri.queryParameters['tokenhash'];

    print('Current URL: $currentUrl');
    print('Token Hash: $tokenHash');

    if (tokenHash == null || tokenHash.isEmpty) {
      print('No token hash found in page parameters');
      return false;
    }

    // Verify the token hash and establish session
    try {
      final verifyResponse = await supabase.auth.verifyOTP(
        tokenHash: tokenHash,
        type: OtpType.recovery,
      );

      if (verifyResponse.user == null) {
        print('Token hash verification failed');
        return false;
      }

      print('Token hash verified successfully, user authenticated');
    } catch (e) {
      print('Error during token hash verification: $e');
      return false;
    }

    // Update the user's password
    final updateResponse = await supabase.auth.updateUser(
      UserAttributes(
        password: newPassword,
      ),
    );

    if (updateResponse.user == null) {
      print('Password update failed');
      return false;
    }

    // Logout the user after successful password update
    await supabase.auth.signOut();

    print('Password updated successfully and user logged out');
    return true;
  } catch (e) {
    print('=== CRITICAL ERROR in updatePassword ===');
    print('Error updating password: $e');
    print('Error type: ${e.runtimeType}');
    print('Stack trace: ${StackTrace.current}');
    return false;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
