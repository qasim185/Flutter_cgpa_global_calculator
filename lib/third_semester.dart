// ignore_for_file: camel_case_types, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class thirdsem extends StatefulWidget {
  const thirdsem({super.key});

  @override
  createState() => _thirdsemstate();
}

class _thirdsemstate extends State<thirdsem> {
  List<SubjectInputCard> subjectCards = [];
  double? cgpa;
  double? percentage;
  InterstitialAd? _interstitialAd;
  late BannerAd _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    loadCGPA();
    loadPercentage();
    loadSubjects();
    _loadInterstitialAd();
    _loadBannerAd();
  }

  //paste oriognal ad UNIT ID ( this is  a test )

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-9300029440125747/3472116151',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          setState(() {
            _interstitialAd = ad;
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (error) {},
      ),
    );
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId:
          'ca-app-pub-9300029440125747/9763914538', // Replace with your ad unit ID
      size: AdSize.banner,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    )..load();
  }

  void addSubject() {
    setState(() {
      subjectCards.add(SubjectInputCard());
    });
  }

  void showClearConfirmationDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to clear your details?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: const Text('Clear'),
              onPressed: () {
                clearDetails(); // Call clearDetails when confirmed
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  void clearDetails() {
    setState(() {
      subjectCards.clear();
      cgpa = null;
      percentage = null;
      saveCGPA(null);
      savePercentage(null);
      saveSubjects([]);
    });
  }

  double calculateCGPA() {
    double totalGP = 0;
    double totalCreditHours = 0;

    for (var card in subjectCards) {
      double obtainedMarks =
          double.tryParse(card.obtainedMarksController.text) ?? 0;
      double creditHour = double.tryParse(card.creditHoursController.text) ?? 0;
      double totalMarks = double.tryParse(card.totalMarksController.text) ?? 0;

      double percentage = (obtainedMarks / totalMarks) * 100;

      // Use calculated percentage directly in the formula
      totalGP += calculateNG(percentage) * creditHour;
      totalCreditHours += creditHour;
    }

    double cgpa = totalGP / totalCreditHours;
    return cgpa;
  }

  double calculateNG(double percentage) {
    if (percentage <= 49) return 0.00;
    if (percentage <= 59) return 2.00;
    if (percentage <= 69) return 2.5;
    if (percentage <= 74) return 3.00;
    if (percentage <= 79) return 3.33;
    if (percentage <= 89) return 3.67;
    if (percentage <= 100) return 4.00;
    return 0; // Default case, if percentage > 100 or negative
  }

  double calculateGP(double creditHours, double obtainedMarks) {
    double ng = calculateNG(obtainedMarks);
    return creditHours * ng;
  }

  double calculatePercentage() {
    double totalObtainedMarks = 0;
    double totalMaximumMarks = 0;

    for (var card in subjectCards) {
      totalObtainedMarks +=
          double.tryParse(card.obtainedMarksController.text) ?? 0;
      totalMaximumMarks += double.tryParse(card.totalMarksController.text) ?? 0;
      double subjectPercentage = (totalObtainedMarks / totalMaximumMarks) * 100;

      // Ensure subject is in percentage form
      if (subjectPercentage < 0 || subjectPercentage > 100) {
        return 0.0; // Or handle invalid percentage accordingly
      }
    }

    double percentage = (totalObtainedMarks / totalMaximumMarks) * 100;
    return percentage;
  }

  Future<void> saveCGPA(double? cgpa) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('thirdcgpa', cgpa ?? 0);
  }

  Future<void> loadCGPA() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    double? loadedCGPA = prefs.getDouble('thirdcgpa');
    setState(() {
      cgpa = loadedCGPA;
    });
  }

  Future<void> savePercentage(double? percentage) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('thirdpercentage', percentage ?? 0);
  }

  Future<void> loadPercentage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    double? loadedPercentage = prefs.getDouble('thirdpercentage');
    setState(() {
      percentage = loadedPercentage;
    });
  }

  Future<void> saveSubjects(List<SubjectInputCard> subjects) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> subjectsData = subjects.map((card) {
      return "${card.subjectNameController.text},${card.totalMarksController.text},${card.obtainedMarksController.text},${card.creditHoursController.text}";
    }).toList();
    await prefs.setStringList('subjectsData3', subjectsData);
  }

  Future<void> loadSubjects() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? subjectsData = prefs.getStringList('subjectsData3');
    if (subjectsData != null) {
      List<SubjectInputCard> loadedSubjects = subjectsData.map((data) {
        List<String> parts = data.split(',');
        SubjectInputCard card = SubjectInputCard();
        card.subjectNameController.text = parts[0];
        card.totalMarksController.text = parts[1];
        card.obtainedMarksController.text = parts[2];
        card.creditHoursController.text = parts[3];
        return card;
      }).toList();
      setState(() {
        subjectCards = loadedSubjects;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3rd Semester'),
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
                      'These calculations will effect your Total CGPA.',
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
      // Add the Sidebar widget here
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  if (cgpa != null && percentage != null)
                    Column(
                      children: [
                        Text(
                          'CGPA: ${cgpa!.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Percentage: ${percentage!.toStringAsFixed(2)}%',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  for (var card in subjectCards) card,
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          addSubject();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          218,
                          213,
                          213,
                        ),
                        foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize
                            .min, // Aligns the icon and text horizontally
                        children: [
                          Icon(Icons.add_circle), // Add your desired icon here
                          SizedBox(
                            width: 8,
                          ), // Adjust the spacing between icon and text
                          Text('Add Subject'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_isAdLoaded) {
                          _interstitialAd?.show();
                        }
                        double calculatedCGPA = calculateCGPA();
                        double calculatedPercentage = calculatePercentage();
                        saveCGPA(calculatedCGPA);
                        savePercentage(calculatedPercentage);
                        saveSubjects(subjectCards);
                        setState(() {
                          cgpa = calculatedCGPA;
                          percentage = calculatedPercentage;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Your results have been successfully calculated go to the top',
                            ),
                            duration: Duration(seconds: 5),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          218,
                          213,
                          213,
                        ),
                        foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize
                            .min, // Aligns the icon and text horizontally
                        children: [
                          Icon(Icons.calculate), // Add your desired icon here
                          SizedBox(
                            width: 8,
                          ), // Adjust the spacing between icon and text
                          Text('Calculate Cgpa'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed:
                          showClearConfirmationDialog, // Show confirmation dialog before clearing
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          218,
                          213,
                          213,
                        ),
                        foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize
                            .min, // Aligns the icon and text horizontally
                        children: [
                          Icon(
                            Icons.delete_sweep,
                          ), // Add your desired icon here
                          SizedBox(
                            width: 8,
                          ), // Adjust the spacing between icon and text
                          Text('Clear Details'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            alignment: Alignment.center,
            // ignore: sort_child_properties_last
            child: AdWidget(ad: _bannerAd),
            width: _bannerAd.size.width.toDouble(),
            height: _bannerAd.size.height.toDouble(),
          ),
        ],
      ),
    );
  }
}

class SubjectInputCard extends StatelessWidget {
  final TextEditingController subjectNameController = TextEditingController();
  final TextEditingController totalMarksController = TextEditingController();
  final TextEditingController obtainedMarksController = TextEditingController();
  final TextEditingController creditHoursController = TextEditingController();

  SubjectInputCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: subjectNameController,
              decoration: const InputDecoration(labelText: 'Subject Name'),
            ),
            TextFormField(
              controller: totalMarksController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Total Marks'),
            ),
            TextFormField(
              controller: obtainedMarksController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Obtained Marks'),
            ),
            TextFormField(
              controller: creditHoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Credit Hours'),
            ),
          ],
        ),
      ),
    );
  }
}
