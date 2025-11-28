import 'package:flutter/material.dart';


class MortgageCalculatorScreen extends StatefulWidget {
  const MortgageCalculatorScreen({super.key});

  @override
  State<MortgageCalculatorScreen> createState() => _MortgageCalculatorScreenState();
}

class _MortgageCalculatorScreenState extends State<MortgageCalculatorScreen> {
  double homePrice = 150000;
  double downPayment = 18000;
  double interestRate = 7.5;
  int loanTerm = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBEEDB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/MortgageCalculatorMoneySymbol.png', height: 30),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Mortgage",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.brown)),
                          Text("Calculator",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.brown)),
                        ],
                      ),
                    ],
                  ),
                  Image.asset('assets/MortgageCalculatorMoneySymbol.png', height: 24),
                ],
              ),

              const SizedBox(height: 40),

              // Reusable widgets
              SliderSection(
                title: "Home Price",
                value: homePrice,
                min: 0,
                max: 999999,
                prefix: "\$",
                onChanged: (val) => setState(() => homePrice = val),
              ),
              const SizedBox(height: 20),
              SliderSection(
                title: "Down Payment",
                value: downPayment,
                min: 0,
                max: 999999,
                prefix: "\$",
                onChanged: (val) => setState(() => downPayment = val),
              ),
              const SizedBox(height: 20),
              SliderSection(
                title: "Interest Rate",
                value: interestRate,
                min: 0,
                max: 20,
                prefix: "%",
                onChanged: (val) => setState(() => interestRate = val),
              ),

              const SizedBox(height: 20),

              LoanTermSelector(
                selectedTerm: loanTerm,
                onTermSelected: (term) => setState(() => loanTerm = term),
              ),

              const Spacer(),

              const CalculateButton(),
            ],
          ),
        ),
      ),
    );
  }
  
  LoanTermSelector({required int selectedTerm, required void Function(dynamic term) onTermSelected}) {}
}

class CalculateButton extends StatelessWidget {
  const CalculateButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // TODO: Implement calculation logic
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.brown,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: const Text(
        'Calculate',
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }
}

class SliderSection extends StatelessWidget {
  final String title;
  final double value;
  final double min;
  final double max;
  final String prefix;
  final ValueChanged<double> onChanged;

  const SliderSection({
    Key? key,
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    this.prefix = '',
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.brown)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: value.clamp(min, max),
                min: min,
                max: max,
                onChanged: onChanged,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$prefix${value.toStringAsFixed(1)}',
              style: const TextStyle(fontSize: 14, color: Colors.brown),
            ),
          ],
        ),
      ],
    );
  }
}