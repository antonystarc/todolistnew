import 'package:flutter/material.dart';

class SimpleCalcPage extends StatefulWidget {
  const SimpleCalcPage({super.key});

  @override
  State<SimpleCalcPage> createState() => _SimpleCalcPageState();
}

class _SimpleCalcPageState extends State<SimpleCalcPage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();

  double? _result;

  void _calculate(String operator) {
    final num1 = double.tryParse(_num1Controller.text);
    final num2 = double.tryParse(_num2Controller.text);

    if (num1 == null || num2 == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid numbers")),
      );
      return;
    }

    setState(() {
      switch (operator) {
        case '+':
          _result = num1 + num2;
          break;
        case '-':
          _result = num1 - num2;
          break;
        case '*':
          _result = num1 * num2;
          break;
        case '/':
          _result = num2 != 0 ? num1 / num2 : double.nan;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 1"),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 2"),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => _calculate('+'),
                  child: const Text("+"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('-'),
                  child: const Text("-"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('*'),
                  child: const Text("*"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate('/'),
                  child: const Text("/"),
                ),
              ],
            ),
            const SizedBox(height: 32),
            if (_result != null)
              Text(
                "Result: $_result",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
