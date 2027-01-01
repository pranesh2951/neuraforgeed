import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class ReferralScreen extends StatefulWidget {
  @override
  _ReferralScreenState createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen> {
  late String referralCode;

  @override
  void initState() {
    super.initState();
    referralCode = generateReferralCode(); // Simulated dynamic code
  }

  String generateReferralCode() {
    // TODO: Replace with actual user ID or backend logic
    return 'neuraforgeed_${DateTime.now().millisecondsSinceEpoch % 100000}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Referral Rewards', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade800, Colors.purpleAccent.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Your Referral Code', style: GoogleFonts.poppins(fontSize: 20, color: Colors.white)),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      referralCode,
                      style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      icon: Icon(Icons.copy, color: Colors.deepPurple),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: referralCode));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Referral code copied!')),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                'Refer 5 friends who buy a course and get 1 free!',
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              LinearProgressIndicator(
                value: 0.4, // Example: 2 out of 5 referrals completed
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                color: Colors.white,
              ),
              SizedBox(height: 10),
              Text('2 of 5 referrals completed', style: GoogleFonts.poppins(color: Colors.white)),
              SizedBox(height: 40),
              ElevatedButton.icon(
                icon: Icon(Icons.share),
                label: Text('Share Referral Code'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: GoogleFonts.poppins(fontSize: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  // TODO: Integrate with share plugin or logic
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}