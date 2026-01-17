// ignore_for_file: use_key_in_widget_constructors, deprecated_member_use

import 'package:flutter/material.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'This is an Global App Developed To Calculate CGPA - Configrable for Every University.',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              'The App now has University of Swabi Older Formula Valid till 2024:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Text(
              'Developed by UOS Student  - Muhammad Qasim Ayaz - BSCS Batch 8th (Graduated 2024)',
              style: TextStyle(fontSize: 18),
            ),
            Text('', style: TextStyle(fontSize: 18)),
            Text(
              'IMPORTANT NOTE:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              'This app does not have any cloud storage If you delete the app, your data can no longer be restored or recovered.',
              style: TextStyle(fontSize: 18),
            ),
            Text('', style: TextStyle(fontSize: 18)),
            Text(
              'App will give you Accurate results but if theres an issue or a Bug then DM me on INSTA',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '#qaxxmm ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
