/// Custom calculator keyboard widget for numeric input and operations
///
/// Provides a grid-based keyboard with:
/// - Digits 0-9 for numeric input
/// - 'C' button for clear functionality
/// - '⌫' button for backspace functionality
/// - Thematic styling based on Material Design 3
/// - Adaptive colors using Theme colorScheme
///
/// {@category Widgets}
/// {@category Calculator}
/// {@category Input}
import 'package:flutter/material.dart';

class CalculatorKeyboardWidget extends StatelessWidget {
  final Function(String value) onKeyPressed; // Callback function triggered when any keyboard button is pressed.

  CalculatorKeyboardWidget({super.key, required this.onKeyPressed});

  final List<String> _buttonValues = const [ // Button values arranged in 3x4 grid layout.
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    'C', '0', '⌫',
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // // 3 buttons per row.
          crossAxisSpacing: 10, // Horizontal spacing between buttons.
          mainAxisSpacing: 10, // Vertical spacing between buttons.
          childAspectRatio: 1.0, // Square buttons (1:1 ratio).
        ),
        itemCount: _buttonValues.length,
        itemBuilder: (context, int index) {
          final String currentValue = _buttonValues[index];
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: currentValue == 'C' || currentValue == '⌫'
                  ? Theme.of(context).colorScheme.secondaryContainer
                  : Theme.of(context).colorScheme.primary,
              foregroundColor: currentValue == 'C' || currentValue == '⌫'
                  ? Theme.of(context).colorScheme.onSecondaryContainer
                  : Theme.of(context).colorScheme.onPrimary,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12.0)),
              ),
            ),
            onPressed: () => onKeyPressed(currentValue),
            child: currentValue == '⌫'
                ? const Icon(Icons.backspace_outlined, size: 24)
                : Text(
              currentValue,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          );
        },
        padding: EdgeInsets.all(16.0),
    );
  }
}