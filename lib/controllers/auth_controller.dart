import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:uuid/uuid.dart';

class FacebookAuthService {
  Future<bool> signIn() async {
    try {
      print("DEBUG: Starting Facebook login...");

      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status != LoginStatus.success) {
        print("FACEBOOK LOGIN FAILED → ${result.status}");
        return false;
      }

      print("FACEBOOK LOGIN SUCCESS → Fetching user data...");

      final data = await FacebookAuth.instance.getUserData();

      final email = data["email"] ?? "${data["id"]}@facebook.com";

      final userInfo = {
        "userMetadata": {
          "email": email,
          "firstName": data["first_name"] ?? "",
          "lastName": data["last_name"] ?? "",
          "currencyInfoForLocale": "",
          "homeLocation": null,
          "locale": "",
          "middleName": "",
          "fbId": data["id"],
        },
        "activeDevice": {
          "deviceId": "flutter-device-id",
          "deviceType": "PHONE",
          "osType": "Android",
          "osVersion": "14",
          "pushNotificationInfo": {"pushNotificationToken": "FAKE_FCM_TOKEN"},
        },
      };

      print("DEBUG: Sending Facebook data to backend...");

      final response = await ApiService().loginUser(userInfo);

      print("BACKEND LOGIN SUCCESS → ${response.data}");
      return true;
    } catch (e) {
      print("FACEBOOK LOGIN ERROR → $e");
      return false;
    }
  }
}
// google_auth_service.dart


class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://216.48.180.46:9998/tripplannerB2B/planB2B/",
      headers: {"Content-Type": "application/json"},
    ),
  );

  Future<Response> loginUser(Map<String, dynamic> userInfo) async {
    return await _dio.post("user/login", data: userInfo);
  }
}

class GoogleAuthService {
     // static const String ClientId =
    //     '103885306234-9u6fmu1k62j7ke2vsglpf9udrs9u8a2p.apps.googleusercontent.com';
   //   Api key =AIzaSyA3KIPS--SAz3OquHUumWCY184Zgil44y
  // '103885306234-9u6fmu1k62j7ke2vsglpf9udrs9u8a2p.apps.googleusercontent.com';
  final GoogleSignIn _google = GoogleSignIn.instance;


  /// ---- SHOW LOADING POPUP ----
  void _showLoader(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,   // user cannot close it
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: Colors.blue),
      ),
    );
  }

  /// ---- HIDE LOADING POPUP ----
  void _hideLoader(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  /// ---- MAIN LOGIN FUNCTION ----
  Future<bool> signIn(BuildContext context) async {
    _showLoader(context);

    try {
      await _google.disconnect();

      await _google.signOut();

      await GoogleSignIn.instance.initialize(
        clientId: "103885306234-hnfqsld6eoe97sv7l8pnfvpkt140su1g.apps.googleusercontent.com", //google sign in key
      );

      debugPrint("GOOGLE INIT → done");

      // ----------------------------------------------------------
      // 🔥 CORRECT LOGIN FLOW FOR NEW GOOGLE SIGN-IN API
      // ----------------------------------------------------------
      if (_google.supportsAuthenticate()) {
        debugPrint("Running authenticate()...");
        await _google.authenticate(); // <-- MUST BE CALLED
      } else {
        debugPrint("❌ authenticate() not supported on this platform");
        _hideLoader(context);
        return false;
      }

      // ----------------------------------------------------------
      // WAIT FOR EVENT (NO TIMEOUT)
      // ----------------------------------------------------------

      final event = await _google.authenticationEvents.first;

      debugPrint("Received event = ${event.runtimeType}");

      if (event is! GoogleSignInAuthenticationEventSignIn) {
        debugPrint("❌ Not a sign-in event");
        _hideLoader(context);
        return false;
      }

      final account = event.user;

      debugPrint("USER SIGNED IN → ${account.email}");

      final auth = account.authentication;
      final idToken = auth.idToken ?? "";

      debugPrint("ID TOKEN LENGTH: ${idToken.length}");

      // ----------------------------------------------------------
      // FCM TOKEN (IGNORE ERRORS)
      // ----------------------------------------------------------
      String? fcmToken;
      try {
        fcmToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        debugPrint("⚠ FCM error: $e");
      }

      // ----------------------------------------------------------
      // SEND TO SERVER
      // ----------------------------------------------------------
      final userInfo = {
        "activeDevice": {
          "deviceId": const Uuid().v4(),
          "deviceType": "mobile",
          "osType": "Android",
          "osVersion": Platform.operatingSystemVersion,
          "pushNotificationInfo": {
            "pushNotificationToken": fcmToken ?? "",
          }
        },
        "userMetadata": {
          "currencyISOCode": "INR",
          "emailId": account.email,
          "firstName": account.displayName?.split(" ").first ?? "",
          "lastName": account.displayName?.split(" ").skip(1).join(" ") ?? "",
          "locale": "en_IN",
          "middleName": "",
          "userFbID": account.photoUrl ?? "",
        },
        "idToken": idToken
      };

      final dio = Dio();
      final response = await dio.post(
        "http://216.48.180.46:9998/tripplannerB2B/planB2B/user/login",
        data: userInfo,
        options: Options(
          headers: {
            "Authorization": "Bearer $idToken",
            "authprovider": "google",
          },
          validateStatus: (s) => s != null && s < 500,
        ),
      );

      _hideLoader(context);

      if (response.statusCode == 200) {
        debugPrint("✔ LOGIN SUCCESS");
        return true;
      } else {
        debugPrint("❌ LOGIN FAILED → ${response.statusCode}");
        return false;
      }
    } catch (e, s) {
      _hideLoader(context);
      debugPrint("⚠ ERROR: $e");
      debugPrint("STACK: $s");
      return false;
    }
  }
}
