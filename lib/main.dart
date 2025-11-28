import "package:flutter/material.dart";

// Entry point of the Flutter application
void main() {
  runApp(const MyApp());
}

// Root widget of the app - Stateless because app configuration doesn't change
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides Material Design and app structure
    return MaterialApp(
      title: 'Simple Calculator',
      debugShowCheckedModeBanner: false, // Clean UI without debug banner
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculatorScreen(),
    );
  }
}

// Calculator screen - StatefulWidget because calculator state changes constantly
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

// State class that holds calculator data and business logic
class _CalculatorScreenState extends State<CalculatorScreen> {
  // State variables to track calculator's current state
  String _output = "0"; // Current display value
  String _currentNumber = ""; // Number currently being typed
  String _previousNumber = ""; // Stored number for operations
  String _operation = ""; // Selected operator (+, -, ×, ÷)

  // Handles number button presses (0-9)
  void _onNumberPressed(String number) {
    setState(() {
      // If display shows "0" or starting new number after operator, replace it
      if (_output == "0" || (_operation.isNotEmpty && _currentNumber.isEmpty)) {
        _currentNumber = number;
        _output = number;
      } else {
        // Otherwise append the number to current input
        _currentNumber += number;
        _output += number;
      }
    });
  }

  // Handles operator button presses (+, -, ×, ÷)
  void _onOperatorPressed(String operator) {
    setState(() {
      // If there's a pending operation, calculate it first
      // Example: 5 + 3 + ... should calculate 5+3 first
      if (_operation.isNotEmpty && _currentNumber.isNotEmpty) {
        _calculate();
      }

      // Store the operator and prepare for next number
      _operation = operator;
      _previousNumber = _currentNumber;
      _currentNumber = "";
      _output = "$_previousNumber $operator";
    });
  }

  // Handles equals (=) button press
  void _onEqualsPressed() {
    setState(() {
      _calculate();
      _operation = ""; // Clear operator after calculation
    });
  }

  // Performs the actual calculation
  void _calculate() {
    // Don't calculate if we don't have all required values
    if (_previousNumber.isEmpty ||
        _currentNumber.isEmpty ||
        _operation.isEmpty) {
      return;
    }

    double result = 0.0;
    double prev = double.parse(_previousNumber);
    double current = double.parse(_currentNumber);

    // Execute the operation based on stored operator
    switch (_operation) {
      case "+":
        result = prev + current;
        break;
      case "-":
        result = prev - current;
        break;
      case "×":
        result = prev * current;
        break;
      case "÷":
        // Error handling for division by zero
        if (current == 0) {
          _showError();
          return;
        }
        result = prev / current;
        break;
    }

    // Format result (remove .0 for whole numbers)
    if (result == result.roundToDouble()) {
      _output = result.toInt().toString();
    } else {
      _output = result.toString();
    }

    // Reset state with result as new current number
    _currentNumber = _output;
    _previousNumber = "";
  }

  // Shows error state (division by zero)
  void _showError() {
    setState(() {
      _output = "Error";
      _currentNumber = "";
      _previousNumber = "";
      _operation = "";
    });
  }

  // Handles clear (C) button press - resets calculator
  void _onClearPressed() {
    setState(() {
      _output = "0";
      _currentNumber = "";
      _previousNumber = "";
      _operation = "";
    });
  }

  // Handles decimal point (.) button press
  void _onDecimalPressed() {
    setState(() {
      // Only add decimal if number doesn't already have one
      if (!_currentNumber.contains(".")) {
        if (_currentNumber.isEmpty) {
          // If starting fresh, begin with "0."
          _currentNumber = "0.";
          _output = "0.";
        } else {
          _currentNumber += ".";
          _output += ".";
        }
      }
    });
  }

  // Handles delete (⌫) button press - removes last digit
  void _onDeletePressed() {
    setState(() {
      if (_currentNumber.isNotEmpty) {
        // Remove last character from both current number and display
        _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        _output = _output.substring(0, _output.length - 1);

        // If nothing left after deletion, show "0"
        if (_currentNumber.isEmpty) {
          _output = "0";
        }
      }
    });
  }

  // Builds the main UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator"), centerTitle: true),
      body: SafeArea(
        // Keeps content away from notches and status bar
        child: Column(
          children: [
            // Display area - takes 1/3 of screen
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight, // Align text to bottom-right
                color: Colors.grey[100], // Light background for display
                child: Text(
                  _output,
                  style: const TextStyle(
                    fontSize: 48, // Large font for visibility
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Button area - takes 2/3 of screen
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                // Using explicit rows for better layout control
                child: Column(
                  children: [
                    _buildButtonRow(["C", "⌫", "÷", "×"]),
                    _buildButtonRow(["7", "8", "9", "-"]),
                    _buildButtonRow(["4", "5", "6", "+"]),
                    _buildButtonRow(["1", "2", "3", "="]),
                    _buildButtonRow(["0", "."]), // "0" will be made wider
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a row of buttons

  Widget _buildButtonRow(List<String> labels) {
    return Expanded(
      child: Row(
        children: labels.map((label) {
          // Make "0" button twice as wide as others
          if (label == "0") {
            return Expanded(
              flex: 2, // Takes 2 columns width
              child: _buildButton(label),
            );
          }
          return Expanded(child: _buildButton(label));
        }).toList(),
      ),
    );
  }

  // Helper method to create an individual button widget
  Widget _buildButton(String label) {
    // Determine button color based on its function
    Color? buttonColor;
    if (label == "C" || label == "⌫") {
      buttonColor = Colors.red[300]; // Red for clear/delete
    } else if (["+", "-", "×", "÷", "="].contains(label)) {
      buttonColor = Colors.blue[300]; // Blue for operators/equals
    } else {
      buttonColor = Colors.grey[300]; // Grey for numbers/decimal
    }

    return Padding(
      padding: const EdgeInsets.all(4.0), // Space around button
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // Rounded corners
          ),
        ),
        onPressed: () => _onButtonPressed(label),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // Central dispatcher that routes button presses to appropriate handlers
  void _onButtonPressed(String label) {
    if (label == "C") {
      _onClearPressed();
    } else if (label == "⌫") {
      _onDeletePressed();
    } else if (label == "=") {
      _onEqualsPressed();
    } else if (["+", "-", "×", "÷"].contains(label)) {
      _onOperatorPressed(label);
    } else if (label == ".") {
      _onDecimalPressed();
    } else {
      _onNumberPressed(label); // Must be a number button (0-9)
    }
  }
}
