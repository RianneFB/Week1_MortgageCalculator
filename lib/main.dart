import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mortgage Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        scaffoldBackgroundColor: const Color(0xFFF5E4D1),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Mortgage Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E4D1),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.brown),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            Text(
              'Your Loan Estimates',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Total Monthly Payment',
              style: TextStyle(color: Colors.brown),
            ),
            SizedBox(height: 10),
            Text(
              '— — — — —',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 30),
            Text('Total principal', style: TextStyle(color: Colors.brown)),
            Text('Total interest payments',
                style: TextStyle(color: Colors.brown)),
            Text('Total loan payments', style: TextStyle(color: Colors.brown)),
            Text('Monthly mortgage payment',
                style: TextStyle(color: Colors.brown)),
            SizedBox(height: 30),
            Text(
              'Show amortization schedule',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
