import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  final double paddingAmount = 4.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [ 
        _buildRow(['7', '8', '9', '/']), 
        _buildRow(['4', '5', '6', '*']),
        _buildRow(['1', '2', '3', '-']),
        _buildRow(['=', '0', ',', '+'])
      ],
    );
  }

  Widget _buildRow(List<String> digits)
  {
    return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: digits.map(
          (e) => Expanded(
            child: Padding(
              padding: EdgeInsetsGeometry.all(paddingAmount * 10),
              child: OutlinedButton(
                onPressed: () {},
                child: Text(e)
              ),
            ),
          ),
        ).toList()
      );
  }
}