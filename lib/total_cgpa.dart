// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TotalCGPAScreen extends StatefulWidget {
  const TotalCGPAScreen({super.key});

  @override
  _TotalCGPAState createState() => _TotalCGPAState();
}

class _TotalCGPAState extends State<TotalCGPAScreen> {
  Map<String, double?> semesterData = {
    'firstcgpa': null,
    'seccgpa': null,
    'thirdcgpa': null,
    'fourthcgpa': null,
    'fifthcgpa': null,
    'sixthcgpa': null,
    'seventhcgpa': null,
    'eightcgpa': null,
  };
  Map<String, double?> semesterPercentage = {
    'firstpercentage': null,
    'secpercentage': null,
    'thirdpercentage': null,
    'fourthpercentage': null,
    'fifthpercentage': null,
    'sixthpercentage': null,
    'seventhpercentage': null,
    'eightpercentage': null,
  };
  double? totalCGPA;
  double? totalPercentage;

  @override
  void initState() {
    super.initState();
    loadSemesterData();
  }

  Future<void> loadSemesterData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    semesterData.forEach((key, value) {
      setState(() {
        semesterData[key] = prefs.getDouble(key);
      });
    });

    semesterPercentage.forEach((key, value) {
      setState(() {
        semesterPercentage[key] = prefs.getDouble(key);
      });
    });

    calculateTotal(); // Calculate total CGPA and percentage
  }

  void calculateTotal() {
    double totalObtainedCGPA = 0;
    double totalObtainedPercentage = 0;
    int semesterCount = 0;

    semesterData.forEach((key, value) {
      if (value != null && !value.isNaN && value != 0) {
        // Check for NaN and zero values
        totalObtainedCGPA += value;
        semesterCount++; // Increment semester count for each non-null, non-NaN, non-zero CGPA value
      }
    });

    semesterPercentage.forEach((key, value) {
      if (value != null && !value.isNaN) {
        // Check for NaN values
        totalObtainedPercentage += value;
      }
    });

    if (semesterCount > 0) {
      totalCGPA = totalObtainedCGPA / semesterCount;
      totalPercentage = totalObtainedPercentage / semesterCount;
    } else {
      // Handle the case where no semesters have valid CGPA
      totalCGPA = 0;
      totalPercentage = 0;
    }

    // Update the UI
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Total CGPA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help),
            onPressed: () {
              // Show help dialog
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Help'),
                    content: const Text(
                      'These are auto calculated based on every semester results.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('Close'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 5),
              const Text('', style: TextStyle(fontSize: 5)),
              const SizedBox(height: 20),
              if (semesterData['firstcgpa'] != null &&
                  semesterPercentage['firstpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '1st Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['firstcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['firstpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['seccgpa'] != null &&
                  semesterPercentage['secpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '2nd Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['seccgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['secpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['thirdcgpa'] != null &&
                  semesterPercentage['thirdpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '3rd Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['thirdcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['thirdpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['fourthcgpa'] != null &&
                  semesterPercentage['fourthpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '4th Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['fourthcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['fourthpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['fifthcgpa'] != null &&
                  semesterPercentage['fifthpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '5th Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['fifthcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['fifthpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['sixthcgpa'] != null &&
                  semesterPercentage['sixthpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '6th Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['sixthcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['sixthpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['seventhcgpa'] != null &&
                  semesterPercentage['seventhpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '7th Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['seventhcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['seventhpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (semesterData['eightcgpa'] != null &&
                  semesterPercentage['eightpercentage'] != null)
                Column(
                  children: [
                    const Text(
                      '8th Semester:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CGPA: ${semesterData['eightcgpa']!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Percentage: ${semesterPercentage['eightpercentage']!.toStringAsFixed(2)}%',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              if (totalCGPA != null && totalPercentage != null)
                Column(
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      'Total CGPA: ${totalCGPA!.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Total Percentage: ${totalPercentage!.toInt()}%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
