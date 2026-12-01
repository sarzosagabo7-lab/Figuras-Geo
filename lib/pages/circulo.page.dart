import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({super.key, this.title = 'Círculo'});

  final String title;

  @override
  State<CirculoPage> createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController radioController = TextEditingController();
  double resultado = 0;
  String? error;

  @override
  void dispose() {
    radioController.dispose();
    super.dispose();
  }

  double? _obtenerRadio() {
    final double? r = double.tryParse(radioController.text.trim());

    if (r == null || r <= 0) {
      setState(() {
        error = 'Ingresa un radio numérico mayor que 0.';
      });
      return null;
    }

    setState(() {
      error = null;
    });
    return r;
  }

  void _calcularArea() {
    final double? r = _obtenerRadio();
    if (r == null) return;

    setState(() {
      resultado = pi * pow(r, 2);
    });
  }

  void _calcularPerimetro() {
    final double? r = _obtenerRadio();
    if (r == null) return;

    setState(() {
      resultado = 2 * pi * r;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Círculo",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: radioController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Radio",
                    prefixIcon: Icon(Icons.radio_button_unchecked, color: Colors.indigo),
                    filled: true,
                    fillColor: Color(0xFFFFF8E1),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _calcularArea,
                      child: const Text('Área'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _calcularPerimetro,
                      child: const Text('Perímetro'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  color: error != null ? Colors.red.shade100 : Colors.amber,
                  child: Text(
                    error ?? "Resultado: ${resultado.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: error != null ? Colors.red.shade900 : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}