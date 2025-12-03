import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:vacays_flutter/views/Onboarding/onboarding_screen.dart';
import 'package:vacays_flutter/views/home/SelectPlanOption/select_option_plan.dart';
import 'package:vacays_flutter/views/home/otp_verification/otp_request_page.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GoogleSignIn.instance.initialize(
    clientId: "103885306234-2l79sbkouoiagl6sqduigva60u48tib2.apps.googleusercontent.com", // ANDROID
    serverClientId: "103885306234-9u6fmu1k62j7ke2vsglpf9udrs9u8a2p.apps.googleusercontent.com", // WEB
  );

  //103885306234-hnfqsld6eoe97sv7l8pnfvpkt140su1g.apps.googleusercontent.com  used in the old project
  // await GoogleSignIn.instance.initialize(
  //   serverClientId:
  //   "103885306234-9u6fmu1k62j7ke2vsglpf9udrs9u8a2p.apps.googleusercontent.com",
  //
  // );
   print("google sign for the clientid serverClientId");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      debugShowCheckedModeBanner: false,//SelectOptionPlan
    // home: const SelectOptionPlan(),
      home: const OnboardingScreen(),

    );
  }
}

