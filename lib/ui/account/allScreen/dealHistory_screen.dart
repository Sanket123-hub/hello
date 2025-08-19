import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DealHistoryScreen extends StatefulWidget {
  const DealHistoryScreen({super.key});

  @override
  State<DealHistoryScreen> createState() => _DealHistoryScreenState();
}

class _DealHistoryScreenState extends State<DealHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(''
            'Deal History',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade700,
          ),
        ),
      ),
      body: Center(
        child: Text(
          'No Data Found',
           style: GoogleFonts.poppins(
          ),
        ),
      ),
    );
  }
}
