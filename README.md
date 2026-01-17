# 🎓 Flutter Global CGPA Calculator

A highly customizable, cross-platform CGPA calculator built with Flutter. This app is designed to be easily adapted for any university's grading system worldwide.

## 📱 App Preview

<p align="center">
  <img src="Screenshot/4.png" width="280" alt="App Screen 1">
  <img src="Screenshot/5.png" width="280" alt="App Screen 2">
  <img src="Screenshot/6.png" width="280" alt="App Screen 3">
</p>

## ✨ Features
* **Universal Compatibility:** Supports multiple university grading systems.
* **Custom Formulas:** Easily integrate your own university's specific grading logic.
* **Full Academic Cycle:** Semester-wise and Cumulative GPA calculation (Semesters 1-8).
* **AdMob Ready:** Integrated Interstitial and Banner ads for monetization.

---

## 🛠 Developer & Code Overview
For developers looking to customize or contribute to this project:

<p align="center">
  <img src="Screenshot/1.png" width="280" alt="Dev Screen 1">
  <img src="Screenshot/2.png" width="280" alt="Dev Screen 2">
  <img src="Screenshot/3.png" width="280" alt="Dev Screen 3">
  <img src="Screenshot/4.png" width="280" alt="App Screen 4">
  <img src="Screenshot/5.png" width="280" alt="App Screen 5">
  <img src="Screenshot/6.png" width="280" alt="App Screen 6">

</p>

---

## 🚀 Setup Instructions

### Step 1: Define the Grading Formula
Determine your university’s grading formula based on its official rules. 
> **💡 Pro Tip:** Copy the grading logic from `calculator.dart` and paste it into an AI tool along with your university’s grading rules. The AI will generate the correct formula in the same format for you.

### Step 2: Configure Ads (Optional)
If you wish to use ads, add your **Application Ad ID** in:
`android/app/src/main/AndroidManifest.xml`

### Step 3: Place Ad Units (Optional)
Add your Interstitial and Banner Ad IDs within the semester files:
`first_semester.dart` through `eight_sem.dart`.

### Step 4: Apply Your Formula
Navigate through each semester file and input your custom formula generated in Step 1.

---

## 🛠 Tech Stack
* **Framework:** Flutter
* **Language:** Dart
* **Ads:** Google Mobile Ads (AdMob)
* **Platform:** Android

## 📝 License
This project is open-source. Feel free to fork and modify it for your own university!
