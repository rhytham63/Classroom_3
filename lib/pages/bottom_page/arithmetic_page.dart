import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final num1Controller = TextEditingController();
  final num2Controller = TextEditingController();
  String? result;

  void _calculate(double Function(double, double) calc) {
    final a = double.tryParse(num1Controller.text);
    final b = double.tryParse(num2Controller.text);
    if (a != null && b != null) {
      setState(() {
        result = calc(a, b).toStringAsFixed(2);
      });
    }
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Arithmetic Calculator',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'First Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Second Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildOperationButton('+', () => _calculate((a, b) => a + b)),
                _buildOperationButton('-', () => _calculate((a, b) => a - b)),
                _buildOperationButton('×', () => _calculate((a, b) => a * b)),
                _buildOperationButton('÷', () => _calculate((a, b) => b != 0 ? a / b : double.nan)),
              ],
            ),
            const SizedBox(height: 30),
            if (result != null)
              Text(
                'Result: $result',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOperationButton(String op, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      child: Text(op, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    );
  }
}