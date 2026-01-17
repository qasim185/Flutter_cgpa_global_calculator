// privacy_policy_screen.dart

import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            Text(
              'Privacy Policy',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'At CGPA Calculator, accessible from whatsapp or website , one of our main priorities is the privacy of our visitors. This Privacy Policy document contains types of information that is collected and recorded by CGPA Calculator and how we use it.',
              style: TextStyle(fontSize: 16),
            ),
            Text(' ', style: TextStyle(fontSize: 18)),
            Text(
              ' Log Files',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'CGPA Calculator follows a standard procedure of using log files.This content may violate our content policy or terms of use. If you believe this to be in error, please submit your feedback.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
