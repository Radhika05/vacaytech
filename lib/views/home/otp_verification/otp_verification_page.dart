import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

class OtpVerificationPage extends StatefulWidget {
  final String mobile;

  const OtpVerificationPage({Key? key, required this.mobile}) : super(key: key);

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final TextEditingController otp1 = TextEditingController();
  final TextEditingController otp2 = TextEditingController();
  final TextEditingController otp3 = TextEditingController();
  final TextEditingController otp4 = TextEditingController();

  final FocusNode f1 = FocusNode();
  final FocusNode f2 = FocusNode();
  final FocusNode f3 = FocusNode();
  final FocusNode f4 = FocusNode();

  final String hardcodedOtp = "0000";

  int secondsRemaining = 60;
  Timer? timer;
  bool isResendEnabled = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    secondsRemaining = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining <= 0) {
        setState(() => isResendEnabled = true);
        t.cancel();
      } else {
        setState(() => secondsRemaining--);
      }
    });
  }

  void clearOtpFields() {
    otp1.clear();
    otp2.clear();
    otp3.clear();
    otp4.clear();
    FocusScope.of(context).requestFocus(f1);
  }

  void resendOtp() {
    if (!isResendEnabled) return;

    clearOtpFields();

    setState(() {
      isResendEnabled = false;
    });

    startTimer();

    // API RESEND PLACEHOLDER
    /*
    ApiService.resendOtp(mobile: widget.mobile);
    */
  }

  void verifyOtp() {
    String enteredOtp = otp1.text + otp2.text + otp3.text + otp4.text;

    if (enteredOtp == hardcodedOtp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("OTP Verified ✅")));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Invalid OTP ❌")));
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    otp1.dispose();
    otp2.dispose();
    otp3.dispose();
    otp4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 340,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/mountain_house.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Enter\nthe OTP",
                      style: GoogleFonts.mPlus1(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Mobile Number +91 ${widget.mobile}",
                      style: GoogleFonts.aBeeZee(
                        color: const Color(0xffA4BAE8),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "You will receive an OTP on your mobile phone.\nPlease enter the OTP key here.",
                      style: GoogleFonts.aBeeZee(
                        color: const Color(0xffA4BAE8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _otpBox(otp1, f1, f2),
                        _otpBox(otp2, f2, f3),
                        _otpBox(otp3, f3, f4),
                        _otpBox(otp4, f4, null),
                      ],
                    ),
                    const SizedBox(height: 25),

                    Text(
                      isResendEnabled
                          ? "You can resend OTP now"
                          : "Resend OTP in $secondsRemaining sec",
                      style: GoogleFonts.aBeeZee(
                        color: const Color(0xff8C9AB5),
                      ),
                    ),
                    const SizedBox(height: 12),

                    OutlinedButton(
                      onPressed: isResendEnabled ? resendOtp : null,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isResendEnabled
                            ? const Color(0xff0740B6)
                            : const Color(0xffF1F4FA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 15),
                      ),
                      child: Text(
                        "RESEND OTP",
                        style: GoogleFonts.aBeeZee(
                          color: isResendEnabled
                              ? Colors.white
                              : const Color(0xff8C9AB5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0B43B6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    "DONE",
                    style: GoogleFonts.aBeeZee(
                      color: Colors.white,
                      fontSize: 16,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _otpBox(TextEditingController controller, FocusNode current, FocusNode? next) {
    return SizedBox(
      width: 55,
      height: 55,
      child: TextField(
        controller: controller,
        focusNode: current,
        textAlign: TextAlign.center,
        maxLength: 1,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xffE8EEF8)),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && next != null) {
            FocusScope.of(context).requestFocus(next);
          }
        },
      ),
    );
  }
}
