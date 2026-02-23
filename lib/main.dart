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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("1"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("2"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("3"),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("4"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("5"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("6"),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("8"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("8"),
              ),
              Container(
                padding: EdgeInsets.all(paddingAmount),
                child: const Text("9"),
              ),
            ],
          ),
        ]
      )
    );
  }
}
