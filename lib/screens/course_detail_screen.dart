import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseName;
  CourseDetailScreen({required this.courseName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$courseName Course', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to $courseName', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            LinearProgressIndicator(value: 0.0, backgroundColor: Colors.grey[300], color: Colors.deepPurple),
            SizedBox(height: 20),
            Text('Course Overview:', style: GoogleFonts.poppins(fontSize: 18)),
            SizedBox(height: 10),
            Text('• Interactive lessons\n• Quizzes\n• Code challenges\n• AI doubt clearing', style: GoogleFonts.poppins(fontSize: 16)),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: GoogleFonts.poppins(fontSize: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                // TODO: Navigate to code editor or lesson screen
              },
              child: Text('Start Learning'),
            ),
          ],
        ),
      ),
    );
  }
}