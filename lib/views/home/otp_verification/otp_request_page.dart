import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'otp_verification_page.dart';

class OtpRequestPage extends StatefulWidget {
  const OtpRequestPage({Key? key}) : super(key: key);

  @override
  State<OtpRequestPage> createState() => _OtpRequestPageState();
}

class _OtpRequestPageState extends State<OtpRequestPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isButtonEnabled = false;
  Country selectedCountry = Country.worldWide;
  String countryCode = "+91";

  void _validateFields() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final mobile = mobileController.text.trim();

    setState(() {
      isButtonEnabled =
          name.isNotEmpty &&
              _isValidEmail(email) &&
              RegExp(r'^[0-9]{10}$').hasMatch(mobile);
    });
  }

  bool _isValidEmail(String email) {
    return RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    ).hasMatch(email);
  }

  void _onRequestOtp() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpVerificationPage(
            mobile: mobileController.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HEADER WITH IMAGE =================
            Container(
              height: 360,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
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
                      "Almost there!\nLet’s save all your effort!",
                      style: GoogleFonts.mPlus1(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Please tell us your name and mobile number which will help us to create your account quickly and save your data.",
                      style: GoogleFonts.aBeeZee(
                        color: const Color(0xffA4BAE8),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= FORM CARD =================
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _inputField(
                        controller: nameController,
                        hint: "Enter your name",
                        validator: (v) =>
                        v!.trim().isEmpty ? "Name required" : null,
                      ),
                      const SizedBox(height: 15),

                      _inputField(
                        controller: emailController,
                        hint: "Email ID",
                        validator: (v) {
                          if (v!.trim().isEmpty) return "Email required";
                          if (!_isValidEmail(v.trim()))
                            return "Invalid Email";
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                    Row(
                      children: [
                        Container(
                          height: 55,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xffE8EEF8)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: InkWell(
                            onTap: () {
                              showCountryPicker(
                                context: context,
                                showPhoneCode: true,
                                onSelect: (Country country) {
                                  setState(() {
                                    selectedCountry = country;
                                    countryCode = "+${country.phoneCode}";
                                  });
                                },
                              );
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  countryCode,
                                  style: GoogleFonts.aBeeZee(
                                    fontSize: 14,
                                    color: const Color(0xff1A1A1A),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.keyboard_arrow_down, size: 18),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 5),

                        Expanded(
                          child: SizedBox(
                            height: 55,
                            child: _inputField(
                              controller: mobileController,
                              hint: "Enter mobile Number",
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              validator: (v) {
                                if (v!.trim().isEmpty) return "Mobile required";
                                if (!RegExp(r'^[0-9]{10}$').hasMatch(v.trim())) {
                                  return "Enter valid 10 digit number";
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                      const SizedBox(height: 25),

                      // ================= BUTTON =================
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed:
                          isButtonEnabled ? _onRequestOtp : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isButtonEnabled
                                ? const Color(0xff1B5CF3) // ENABLED
                                : const Color(0xffEEF2FA), // DISABLED
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            "REQUEST OTP",
                            style: GoogleFonts.aBeeZee(
                              color: isButtonEnabled
                                  ? Colors.white
                                  : const Color(0xffA5B4D0),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD WIDGET =================

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
  }) {
    return TextFormField(
      controller: controller,
      maxLength: maxLength,
      keyboardType: keyboardType,
      onChanged: (_) => _validateFields(),
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        counterText: "",
        hintStyle: const TextStyle(color: Color(0xffC3CDE2)),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffE8EEF8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffE8EEF8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xff1B5CF3)),
        ),
      ),
    );
  }
}
