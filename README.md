## Simple Calculator
 - A clean, functional calculator app built with Flutter that supports basic arithmetic operations, decimal numbers, and error handling.
📱 Features

   - ✅ Basic arithmetic operations (+, -, ×, ÷)
   - ✅ Decimal point support
   -  ✅ Clear (C) and Delete (⌫) functionality
   -  ✅ Chained operations (e.g., 5 + 3 + 2 =)
   -  ✅ Division by zero error handling
    - ✅ Responsive, mobile-friendly design
    - ✅ Color-coded buttons for better UX
    - ✅ Formatted results (removes trailing .0 for  whole numbers)

## 🚀 Getting Started
### Prerequisites

    Flutter SDK (version 3.0 or higher)
    Dart SDK (comes with Flutter)
    An IDE (VS Code, Android Studio, or IntelliJ IDEA)

### Installation Steps
```bash
 git Clone https://github.com/ImmanuelJoya/FlutterCla.git


Copy

mkdir simple_calculator
cd simple_calculator

Create a new Flutter project (if starting fresh)
bash
Copy

flutter create .

Replace the code

    Open lib/main.dart
    Replace its contents with the calculator code
    Save the file

Run the app
bash

    Copy

    flutter run

        Connect a device or start an emulator
        The app will launch automatically

📂 Code Structure
Copy

lib/
└── main.dart          # Main application file (all code here)

Key Components Explained
Table
Copy
Component	Description
MyApp	Root widget, configures MaterialApp theme and home screen
CalculatorScreen	StatefulWidget that manages calculator UI
_CalculatorScreenState	Holds all state variables and business logic
_onNumberPressed()	Handles number button taps (0-9)
_onOperatorPressed()	Handles operator taps (+, -, ×, ÷)
_calculate()	Performs the actual arithmetic operation
_buildButtonRow()	Creates rows of buttons with proper spacing
_buildButton()	Generates individual styled buttons
State Variables
dart
Copy

String _output = "0";         // What's displayed on screen
String _currentNumber = "";   // Number being typed
String _previousNumber = "";  // Stored number for operations
String _operation = "";       // Selected operator