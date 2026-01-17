// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors

import 'package:cgpa_calculator_global/ToDolist.dart';
import 'package:cgpa_calculator_global/privacy_policy_screen.dart';
import 'package:flutter/material.dart';
import 'about.dart';
import 'eight_sem.dart';
import 'fifth_sem.dart';
import 'first_semester.dart';
import 'fourth_sem.dart';
import 'sec_semester.dart';
import 'seventh_sem.dart';
import 'sixth_sem.dart';
import 'third_semester.dart';
import 'total_cgpa.dart';

class Sidebar extends StatelessWidget {
  const Sidebar();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(color: const Color(0xFFFFFFFF)),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              ListTile(
                title: Padding(
                  padding: const EdgeInsets.only(
                    top: 50.0,
                  ), // Add padding to move the text down
                  child: Center(
                    child: Text(
                      'CGPA CALCULATOR',
                      style: TextStyle(
                        color: const Color(0xFF5C5E64),
                        fontSize: 18.0,
                        fontFamily: 'YourFont',
                      ),
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              // Stroke Line
              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.run_circle, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '1st Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FirstSemester()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.book, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '2nd Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => secsem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.window, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '3rd Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => thirdsem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.bookmark, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '4th Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FourthSem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.earbuds, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '5th Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FifthSem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.laptop, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '6th Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SixthSem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.camera, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '7th Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SeventhSem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.apple, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        '8th Semester',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EightSem()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.menu, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        'Total CGPA',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TotalCGPAScreen()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.today_rounded, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        'To Do',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ToDoListScreen()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.apps, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        'About',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AboutMeScreen()),
                  );
                },
              ),

              ListTile(
                title: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.info_outline, color: Color(0xFF5C5E64)),
                      SizedBox(width: 10),
                      Text(
                        'Privacy Policy',
                        style: TextStyle(
                          color: Color(0xFF5C5E64),
                          fontSize: 18.0,
                          fontFamily: 'YourFont',
                        ),
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PrivacyPolicyScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
