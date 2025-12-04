import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auth_app/widgets/components/Button.dart';
import 'package:auth_app/widgets/components/text_input.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  static final TextEditingController emailController = TextEditingController();
  static final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
        
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
              'Continue to log in' ,
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black87
              ),
            ),
             SizedBox(height: 10),
            
            Text(
              'Let’s get you started.',
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Colors.black54
              ),
            ),
              ],
            ),
           ),
            SizedBox(height: 10,),
            TextInput(
                  placeholder: "Email address",
                  controller: emailController,
                ),
            SizedBox(height:10),
             TextInput(
              placeholder: "Password",
              isPassword: true,   
              controller: passwordController,
            ),

            SizedBox(height:10),
            Button(
              text: "Continue",
              onPressed: () {},
              bottomText: "Forgot Password?",
            ),
             SizedBox(height:10),
            Text(
              "OR",
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black54
              ),
              textAlign: TextAlign.center,
            ),
          ],
          ),
        ),
    );
  }
}