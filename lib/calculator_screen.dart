import 'package:flutter/material.dart';

import 'dandelion_theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final firstNumberController = TextEditingController();
  final secondNumberController = TextEditingController();
  String result = '0';
  String operationLabel = 'Enter two numbers';

  void calculate(String operation) {
    final first = double.tryParse(firstNumberController.text.trim());
    final second = double.tryParse(secondNumberController.text.trim());
    if (first == null ||
        second == null ||
        !first.isFinite ||
        !second.isFinite) {
      setState(() {
        result = 'Invalid input';
        operationLabel = 'Please enter two valid numbers';
      });
      return;
    }
    if (operation == '÷' && second == 0) {
      setState(() {
        result = 'Cannot divide by zero';
        operationLabel = 'Please change the second number';
      });
      return;
    }
    double answer;
    switch (operation) {
      case '+':
        answer = first + second;
        break;
      case '-':
        answer = first - second;
        break;
      case '×':
        answer = first * second;
        break;
      case '÷':
        answer = first / second;
        break;
      default:
        return;
    }
    setState(() {
      result = answer.toString();
      operationLabel = '$first $operation $second';
    });
  }

  void clearCalculator() {
    firstNumberController.clear();
    secondNumberController.clear();
    setState(() {
      result = '0';
      operationLabel = 'Enter two numbers';
    });
  }

  @override
  void dispose() {
    firstNumberController.dispose();
    secondNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Stateful Calculator')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < 520;
          final horizontalPadding = narrow ? 16.0 : 24.0;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              narrow ? 16 : 24,
              horizontalPadding,
              24,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        padding: EdgeInsets.all(narrow ? 16 : 22),
                        decoration: BoxDecoration(
                          color: DandelionTheme.paleYellow,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Icon(
                          Icons.calculate_rounded,
                          size: narrow ? 44 : 52,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'BASIC CALCULATOR',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: narrow ? 20 : 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Enter two numbers and choose an operation',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: DandelionTheme.muted),
                    ),
                    const SizedBox(height: 26),
                    if (narrow) ...[
                      _numberField(
                        controller: firstNumberController,
                        label: 'First Number',
                        hint: 'Enter the first number',
                        icon: Icons.looks_one_rounded,
                      ),
                      const SizedBox(height: 14),
                      _numberField(
                        controller: secondNumberController,
                        label: 'Second Number',
                        hint: 'Enter the second number',
                        icon: Icons.looks_two_rounded,
                      ),
                    ] else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _numberField(
                              controller: firstNumberController,
                              label: 'First Number',
                              hint: 'Enter the first number',
                              icon: Icons.looks_one_rounded,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: _numberField(
                              controller: secondNumberController,
                              label: 'Second Number',
                              hint: 'Enter the second number',
                              icon: Icons.looks_two_rounded,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: _operationButton('+', '+')),
                        const SizedBox(width: 8),
                        Expanded(child: _operationButton('−', '-')),
                        const SizedBox(width: 8),
                        Expanded(child: _operationButton('×', '×')),
                        const SizedBox(width: 8),
                        Expanded(child: _operationButton('÷', '÷')),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: EdgeInsets.all(narrow ? 18 : 26),
                      decoration: BoxDecoration(
                        color: DandelionTheme.paleYellow,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: DandelionTheme.yellow),
                      ),
                      child: Column(
                        children: [
                          Text(
                            operationLabel,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: DandelionTheme.muted),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'RESULT',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: SelectableText(
                              result,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: narrow ? 28 : 32,
                                fontWeight: FontWeight.w900,
                                color: DandelionTheme.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: clearCalculator,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Clear'),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Created by: Ma. Bea Julia L. Burias\nSection: 3450',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: DandelionTheme.muted),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _operationButton(String symbol, String operation) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: () => calculate(operation),
        style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
        child: Text(symbol, style: const TextStyle(fontSize: 26)),
      ),
    );
  }

  Widget _numberField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
    );
  }
}
