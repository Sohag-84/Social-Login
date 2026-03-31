import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  Future<void> signin() async {
    try {
      await googleSignIn.initialize(
        serverClientId:
            "2628843116-b8csojq1mfijghga37sastjd1gh4u956.apps.googleusercontent.com",
        // "2628843116-eamibi1g2c7p0epl3pnkgt18mi2cidbl.apps.googleusercontent.com",
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.authenticate();

      print("Google user: $googleUser");

      if (googleUser == null) {
        print("User cancelled login");
        return;
      }

      final auth = await googleUser.authentication;

      print("User Token: ${auth.idToken}");
      debugPrint("User name: ${googleUser.displayName}");
      debugPrint("User name: ${googleUser.photoUrl}");

      Fluttertoast.showToast(
        msg: "User name: ${googleUser.displayName}",
        toastLength: Toast.LENGTH_LONG,
      );
    } catch (e) {
      print("Error: $e");
    }
  }
}
