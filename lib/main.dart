import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

void main() {
  runApp(const OrchoLogApp());
}

class OrchoLogApp extends StatelessWidget {
  const OrchoLogApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OL Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: .fromSeed(seedColor: Colors.blueGrey),
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
          labelSmall: TextStyle(
            color: Colors.blue.withValues().withAlpha(200),
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ),
      home: const HomePage(title: 'Home Page'),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) => ListTile(
          leading: SvgPicture.asset(
            'assets/pictures/drop.svg', 
            height: 25, 
            width: 25, 
            colorFilter: ColorFilter.saturation(2)
            ),
          title: Text(
            'Item',
            style: theme.textTheme.bodyMedium,
            ),
          subtitle: Text(
            (index + 1).toString(),
            style: theme.textTheme.labelSmall,
            ),
        ),
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
