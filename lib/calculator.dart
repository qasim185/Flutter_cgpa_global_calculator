// No changes needed in this file
class CGPACalculator {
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
}
