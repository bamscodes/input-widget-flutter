import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Bungkusnya, jangan dihapus
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextFieldWidget(),
    );
  }
}

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({super.key});

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Di sini sekarang return Scaffold, bukan Column lagi
    return Scaffold(
      appBar: AppBar(
        title: const Text('TextField Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.text,
              obscureText: false,
              decoration: const InputDecoration(
                hintText: 'Write your name here...',
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
              onChanged: (String value) {
                debugPrint("Updated : $value");
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Submit'),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Halo!'),
                      content: Text('Hello, ${_controller.text}'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // buat nutup dialog
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}