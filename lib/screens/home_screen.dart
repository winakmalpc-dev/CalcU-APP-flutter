import 'package:flutter/material.dart';
import 'package:calcu/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _output = "0";
  String _expression = "";
  double num1 = 0;
  double num2 = 0;
  String operand = "";

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _expression = "";
        num1 = 0;
        num2 = 0;
        operand = "";
      } else if (buttonText == "DEL") {
        if (_output.isNotEmpty && _output != "0") {
          _output = _output.substring(0, _output.length - 1);
          if (_output.isEmpty) _output = "0";
        }
      } else if (buttonText == "=") {
        if (operand.isNotEmpty && num1 != 0) {
          num2 = double.parse(_output);
          if (operand == "+") {
            _output = (num1 + num2).toString();
          } else if (operand == "-") {
            _output = (num1 - num2).toString();
          } else if (operand == "×") {
            _output = (num1 * num2).toString();
          } else if (operand == "÷") {
            _output = num2 != 0 ? (num1 / num2).toString() : "Error";
          }
          _expression = "$num1 $operand $num2 =";
          operand = "";
          num1 = 0;
          num2 = 0;
        }
      } else if (["+", "-", "×", "÷"].contains(buttonText)) {
        if (_output != "Error") {
          num1 = double.parse(_output);
          operand = buttonText;
          _expression = "$num1 $operand";
          _output = "0";
        }
      } else {
        if (_output == "0" || _output == "Error") {
          _output = buttonText;
        } else {
          _output += buttonText;
        }
      }
    });
  }

  Widget _buildButton(String text, {Color? color, bool isWide = false}) {
    return Container(
      margin: const EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: () => _buttonPressed(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Theme.of(context).colorScheme.surface,
          foregroundColor: color != null ? Colors.white : Theme.of(context).colorScheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          minimumSize: Size(isWide ? 152 : 70, 70),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CalcU'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Display Area
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: TextStyle(
                      fontSize: 20,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _output,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          // Buttons Area
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  // First Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("C", color: Colors.red),
                      _buildButton("DEL", color: Colors.orange),
                      _buildButton("÷", color: Colors.blue),
                      _buildButton("×", color: Colors.blue),
                    ],
                  ),
                  // Second Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("7"),
                      _buildButton("8"),
                      _buildButton("9"),
                      _buildButton("-", color: Colors.blue),
                    ],
                  ),
                  // Third Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("4"),
                      _buildButton("5"),
                      _buildButton("6"),
                      _buildButton("+", color: Colors.blue),
                    ],
                  ),
                  // Fourth Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("1"),
                      _buildButton("2"),
                      _buildButton("3"),
                      _buildButton("=", color: Colors.green, isWide: false),
                    ],
                  ),
                  // Fifth Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton("0", isWide: true),
                      _buildButton("."),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}