/// Main calculator screen for tip calculation
///
/// Handles bill input, tip percentage selection, and displays
/// calculated tip amount and total with localization support.

import 'package:flutter/material.dart';
import 'package:tip_calculator/l10n/app_localizations.dart';
import 'package:tip_calculator/widgets/calculator_keyboard_widget.dart';

/// HomeScreen - primary calculator interface
///
/// Provides interactive tip calculation with:
/// - Bill amount input via custom keyboard
/// - Tip percentage selection via slider
/// - Real-time calculation updates
/// - Multi-language support through AppLocalizations
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  _HomeScreen createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  String billInput = ""; // Current bill amount as string for flexible input handling.

  double sliderStep = 1; // Slider position index mapping to tip percentages.
  final List<double> tipPercentages = [0.05, 0.10, 0.15, 0.20]; // Available tip percentages (5%, 10%, 15%, 20%).

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    double tipRate = tipPercentages[sliderStep.round()]; // Calculate current tip rate based on slider position.
    double billAmount = double.tryParse(billInput) ?? 0.0; // Parse bill amount with fallback to 0.0 for invalid input.

    // Calculate tip and total amounts.
    double tipAmount = billAmount * tipRate;
    double totalAmount = billAmount + tipAmount;

    // Format displayed values (show 0.00 when no bill amount).
    String formattedTotal = billAmount > 0 ? totalAmount.toStringAsFixed(2) : "0.00";
    String formattedTip = tipAmount.toStringAsFixed(2);

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.appName)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(AppLocalizations.of(context)!.totalAmount, style: const TextStyle(fontSize: 16)),
                Text(
                  billInput.isEmpty ? "0" : billInput,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 36),
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context)!.tips(formattedTip, (tipRate * 100).round()),
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
                Text(
                  AppLocalizations.of(context)!.total(formattedTotal),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Slider(
            value: sliderStep,
            onChanged:(value) {
              setState(() {
                sliderStep = value;
              });
            },
            min: 0, // Maps to 5% (index 0 in tipPercentages).
            max: 3, // Maps to 20% (index 3 in tipPercentages).
            divisions: 3, // 4 positions total (0,1,2,3).
            label: "${(tipPercentages[sliderStep.round()] * 100).round()}%",
          ),
          const SizedBox(height: 20),
          Expanded(
            child: CalculatorKeyboardWidget(
              onKeyPressed: OnCalculatorKeyPressed,
            ),
          ),
        ],
      ),
    );
  }


  /// Handles calculator keyboard button presses
  ///
  /// [value] - the pressed button value (digit, 'C', or '⌫')
  ///
  /// Examples:
  /// - Digits ('0'-'9') append to billInput
  /// - 'C' clears the entire billInput
  /// - '⌫' removes the last character (backspace)
  void OnCalculatorKeyPressed(String value) {
    setState(() {
      if(value == "C") {
        billInput = "";
      } else if(value == "⌫") {
        if (billInput.isNotEmpty) {
          billInput = billInput.substring(0, billInput.length - 1);
        }
      } else {
        billInput += value;
      }
    });
  }
}