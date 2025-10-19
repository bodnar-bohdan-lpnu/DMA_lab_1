import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IoT Контролер',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  final TextEditingController _textController = TextEditingController();
  
  // Список IoT команд
  final Map<String, String> _commands = {
    'reset': 'reset',
    'restart': 'halve', 
    'boost': 'multiply',
    'increment': 'add10',
    'debug': 'add42',
  };

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _processInput() {
    final input = _textController.text.trim();
    if (input.isEmpty) return;
    
    // Перевіряємо чи це IoT команда
    final lowerInput = input.toLowerCase();
    if (_commands.containsKey(lowerInput)) {
      _processCommand(lowerInput);
    } else {
      // Спробуємо конвертувати в число
      final number = int.tryParse(input);
      if (number != null) {
        setState(() {
          _counter += number;
        });
      } else {
        // Додаємо довжину тексту
        final length = input.length;
        setState(() {
          _counter += length;
        });
      }
    }
    
    _textController.clear();
  }

  void _processCommand(String command) {
    final action = _commands[command]!;
    
    setState(() {
      switch (action) {
        case 'reset':
          _counter = 0;
          break;
        case 'halve':
          _counter = (_counter / 2).floor();
          break;
        case 'multiply':
          _counter *= 2;
          break;
        case 'add10':
          _counter += 10;
          break;
        case 'add42':
          _counter += 42;
          break;
      }
    });
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Лічильник
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Text(
                    'Поточне значення:',
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    '$_counter',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Поле вводу
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Введіть IoT команду, число або текст',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _processInput(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _processInput,
                  child: const Text('Ввести'),
                ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text('+1'),
            ),
            
            const SizedBox(height: 20),
            
            // Список IoT команд
            Container(
              width: double.maxFinite,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'IoT команди:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ..._commands.keys.map((command) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: SelectableText(
                        command,
                        style: const TextStyle(
                          fontSize: 18,
                          fontFamily: 'monospace',
                          color: Colors.blue,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
