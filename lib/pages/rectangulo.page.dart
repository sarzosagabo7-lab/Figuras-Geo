import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({super.key, this.title = 'Rectángulo'});

  final String title;

  @override
  State<RectanguloPage> createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController baseController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  double resultado = 0;
  String? error;

  @override
  void dispose() {
    baseController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  (double?, double?) _obtenerDimensiones() {
    final double? b = double.tryParse(baseController.text.trim());
    final double? h = double.tryParse(alturaController.text.trim());

    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() {
        error = 'Ingresa Base y Altura numéricas mayores que 0.';
      });
      return (null, null);
    }

    setState(() {
      error = null;
    });
    return (b, h);
  }

  void _calcularArea() {
    final (b, h) = _obtenerDimensiones();
    if (b == null || h == null) return;

    setState(() {
      resultado = b * h;
    });
  }

  void _calcularPerimetro() {
    final (b, h) = _obtenerDimensiones();
    if (b == null || h == null) return;

    setState(() {
      resultado = 2 * (b + h);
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
                  "Rectángulo",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: baseController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Base",
                    prefixIcon: Icon(Icons.straighten, color: Colors.indigo),
                    filled: true,
                    fillColor: Color(0xFFFFF8E1),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: alturaController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: "Altura",
                    prefixIcon: Icon(Icons.height, color: Colors.teal),
                    filled: true,
                    fillColor: Color(0xFFE0F2F1),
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