import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final String? leftIconSvgPath; 
  final double borderRadius;
  final double height;
  final FontWeight fontWeight;
  final String? bottomText; 

  const Button({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = Colors.black,
    this.textColor = Colors.white,
    this.leftIconSvgPath, 
    this.borderRadius = 32,
    this.height = 52,
    this.fontWeight = FontWeight.w600,
    this.bottomText, 
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            onPressed: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leftIconSvgPath != null) ...[
                  SvgPicture.asset(
                    leftIconSvgPath!,
                    height: 24,
                    width: 24,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  text,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: fontWeight,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),

        if (bottomText != null) ...[
          const SizedBox(height: 6),
          Text(
            bottomText!,
            style: GoogleFonts.manrope(
              fontSize: 15,
              color: Color(0xFF9013FE),
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ],
    );
  }
}
