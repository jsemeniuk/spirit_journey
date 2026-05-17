import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: const IconButton(
            icon: Icon(Icons.menu),
            tooltip: 'Navigation menu',
            onPressed: null,
            ),
          title: Align(
            alignment: Alignment.center,
            child: Text('Spirit Journey'),
          ),
        ),
        body: Center(
          child: TestPage(),
        ),
      ),
    );
  }
}

class TestPage extends StatelessWidget {
  TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          Row(
              spacing: 5.0,
              children: [
                ItsAButton(),
              ],
            ),
          Row(
              spacing: 5.0,
              children: [
                ItsATextField(),
              ],
            ),
          Row(
              spacing: 5.0,
              children: [
                ItsAPlaceholder(),
              ],
            ),
          Row(
              spacing: 5.0,
              children: [
                Counter(),
              ],
            ),
        ],
      ),
    );
  }
}

class ItsAButton extends StatelessWidget {
  const ItsAButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print('Button was clicked!');
      },
      child: Container(
        width: 150,
        height: 50,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: const Color.fromARGB(249, 205, 67, 186),
        ),
        child: const Center(child: Text('Click me!')),
      ),
    );
  }
}

class ItsAPlaceholder extends StatelessWidget {
  const ItsAPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Placeholder(
      color: const Color.fromARGB(248, 60, 40, 212),
    );
  }
}

class ItsATextField extends StatefulWidget {
  const ItsATextField({super.key});

  @override
  State<ItsATextField> createState() => _ItsATextFieldState();
}

class _ItsATextFieldState extends State<ItsATextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: TextField(
        obscureText: false,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          suffixIcon: Icon(Icons.clear),
          border: OutlineInputBorder(),
          labelText: 'Type something',
          hintText: 'Just try typing',
          helperText: 'Here to help you',
        ),
        onSubmitted: (String value) async {
            await showDialog<void>(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text('Thanks!'),
                  content: Text(
                    'You typed "$value", which has length ${value.characters.length}.',
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('OK'),
                    ),
                  ],
                );
              },
            );
          },
      ),
    );
  }
}

class CounterDisplay extends StatelessWidget {
  const CounterDisplay({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Text('Count: $count');
  }
}

class CounterIncrementor extends StatelessWidget {
  const CounterIncrementor({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: const Text('Increment'));
  }
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _counter = 0;

  void _increment() {
    setState(() {
      ++_counter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CounterIncrementor(onPressed: _increment),
        const SizedBox(width: 16),
        CounterDisplay(count: _counter),
      ],
    );
  }
}

