// ignore_for_file: use_key_in_widget_constructors, library_private_types_in_public_api, sort_child_properties_last, avoid_print

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'sidebar.dart';

class CGPACalculatorApp extends StatelessWidget {
  const CGPACalculatorApp({Key? key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CGPA CALCULATOR',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      home: const CGPACalculatorScreen(),
    );
  }
}

class CGPACalculatorScreen extends StatefulWidget {
  const CGPACalculatorScreen({Key? key});

  @override
  _CGPACalculatorScreenState createState() => _CGPACalculatorScreenState();
}

class _CGPACalculatorScreenState extends State<CGPACalculatorScreen> {
  List<SubjectInputCard> subjectCards = [];
  double? cgpa;
  double? percentage;
  InterstitialAd? _interstitialAd;
  bool _isAdLoaded = false;
  late BannerAd _bannerAd;

  @override
  void initState() {
    super.initState();
    _loadInterstitialAd();
    _initBannerAd();
  }

  void _initBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-9300029440125747/2120546048',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {
            // Banner ad is loaded
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    );
    _bannerAd.load();
  }

  @override
  void dispose() {
    _bannerAd.dispose();
    super.dispose();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-9300029440125747/1097537208',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CGPA Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Help'),
                  content: const Text(
                    'Calculation on this screen will not affect your Total CGPA or Result - this screen is a standalone Calculator.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      drawer: const Sidebar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (cgpa != null && percentage != null) ...[
              const SizedBox(height: 20),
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
                  backgroundColor: const Color.fromARGB(255, 218, 213, 213),
                  foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_circle),
                    SizedBox(width: 8),
                    Text('Add Subject'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: calculateCGPAAndShowAd,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 218, 213, 213),
                  foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calculate),
                    SizedBox(width: 8),
                    Text('Calculate CGPA'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: showClearConfirmationDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 218, 213, 213),
                  foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.delete_sweep),
                    SizedBox(width: 8),
                    Text('Clear Details'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        alignment: Alignment.center,
        child: AdWidget(ad: _bannerAd),
        width: _bannerAd.size.width.toDouble(),
        height: _bannerAd.size.height.toDouble(),
      ),
    );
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
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Clear'),
              onPressed: () {
                clearDetails();
                Navigator.of(context).pop();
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

  void saveCGPA(double? cgpa) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('cgpa_calculator_cgpa', cgpa ?? 0);
  }

  void savePercentage(double? percentage) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('cgpa_calculator_per', percentage ?? 0);
  }

  void calculateCGPAAndShowAd() {
    double calculatedCGPA = calculateCGPA();
    double calculatedPercentage = calculatePercentage();
    saveCGPA(calculatedCGPA);
    savePercentage(calculatedPercentage);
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
    _showInterstitialAd();
  }

  void _showInterstitialAd() {
    if (_isAdLoaded) {
      _interstitialAd?.show();
    } else {
      print('Interstitial ad not loaded yet.');
    }
  }
}

class SubjectInputCard extends StatelessWidget {
  final TextEditingController subjectNameController = TextEditingController();
  final TextEditingController totalMarksController = TextEditingController();
  final TextEditingController obtainedMarksController = TextEditingController();
  final TextEditingController creditHoursController = TextEditingController();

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
