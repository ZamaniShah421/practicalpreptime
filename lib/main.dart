import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final TextEditingController celciusCont = TextEditingController();

  double fahrenheit = 0;
  String errorMessage = '';

  void convertTemperature() {
    double? celcius = double.tryParse(
      celciusCont.text,
    );

    if (celcius == null) {
      setState(() {
        errorMessage = 'Please enter a valid number.';
      });

      return;
    }

    if (celcius <= 0) {
      setState(() {
        errorMessage = 'Temperature must be greater than 0.';
      });

      return;
    }

    setState(() {
      fahrenheit = (celcius * 9 / 5) + 32;
      errorMessage = '';
    });
  }

  @override
  void dispose() {
    celciusCont.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Temperature Converter!'),
      ),

      body: Padding(
          padding: const EdgeInsets.all(20),

      child: Column(
        children: [
          TextField(
            controller: celciusCont,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Temperature in Celsius',
              border: OutlineInputBorder(),
            ),
          ),
          
          const SizedBox(
            height: 20,
          ),
          
          ElevatedButton(
              onPressed: convertTemperature, 
              child: const Text('Convert')
          ),
          
          const SizedBox(
            height: 20,
          ),

          if (errorMessage.isNotEmpty)
            Text(
              errorMessage,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          
          Text(
            'Fahrenheit: ${fahrenheit.toStringAsFixed(2)} °F',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      )
    );
  }
}
