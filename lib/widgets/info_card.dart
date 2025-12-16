import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoCardPage extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String textValue;
  final String textLabel;
  final double fontSizeValue;
  final double fontSizeLabel;

  const InfoCardPage({
    super.key,
    required this.icon,
    required this.textLabel,
    required this.textValue,
    required this.iconColor,
    this.fontSizeLabel = 14,
    this.fontSizeValue = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: iconColor),
          const SizedBox(height: 10),
          Text(
            textValue,
            style: GoogleFonts.poppins(
              fontSize: fontSizeValue,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            textLabel,
            style: GoogleFonts.poppins(
              fontSize: fontSizeLabel,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
