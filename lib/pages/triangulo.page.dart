import 'package:flutter/material.dart';

class TrianguloPage extends StatefulWidget {
  const TrianguloPage({super.key, this.title = 'Triángulo'});

  final String title;

  @override
  State<TrianguloPage> createState() => _TrianguloPageState();
}

class _TrianguloPageState extends State<TrianguloPage> {
  final TextEditingController baseController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();

  double resultado = 0;
  String? errorMensaje;

  static const Color _bgDark = Color(0xFF0B1120);
  static const Color _cardDark = Color(0xFF111827);
  static const Color _inputFill = Color(0xFF1E293B);
  static const Color _emerald = Color(0xFF10B981);
  static const Color _cyan = Color(0xFF06B6D4);
  static const Color _borderSubtle = Color(0xFF283548);

  @override
  void dispose() {
    baseController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  void _calcularArea() {
    final double? b = double.tryParse(baseController.text.trim());
    final double? h = double.tryParse(alturaController.text.trim());

    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() {
        errorMensaje = 'Ingresa valores numéricos mayores a 0 para base y altura.';
      });
      return;
    }

    setState(() {
      errorMensaje = null;
      resultado = (b * h) / 2;
    });
  }

  void _limpiar() {
    setState(() {
      baseController.clear();
      alturaController.clear();
      resultado = 0;
      errorMensaje = null;
    });
  }

  InputDecoration _estiloInput({
    required String label,
    required String hint,
    required IconData icono,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: Color(0xFF94A3B8)),
      hintStyle: const TextStyle(color: Color(0xFF64748B)),
      prefixIcon: Icon(icono, color: _cyan),
      filled: true,
      fillColor: _inputFill,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _emerald, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFF87171)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFF87171), width: 1.8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _cardDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _emerald.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.change_history_rounded,
                color: _emerald,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _limpiar,
            tooltip: 'Limpiar',
            icon: const Icon(Icons.refresh_rounded, color: Color(0xFF94A3B8)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Tarjeta principal de datos
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _cardDark,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _borderSubtle),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.architecture_rounded, color: _cyan, size: 22),
                          const SizedBox(width: 8),
                          const Text(
                            'Cálculo de Área',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _cyan.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'A = (b × h) / 2',
                              style: TextStyle(
                                color: _cyan,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: baseController,
                        style: const TextStyle(color: Colors.white),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: _estiloInput(
                          label: 'Base',
                          hint: 'Ej. 10',
                          icono: Icons.straighten_rounded,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: alturaController,
                        style: const TextStyle(color: Colors.white),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: _estiloInput(
                          label: 'Altura',
                          hint: 'Ej. 5',
                          icono: Icons.height_rounded,
                        ),
                      ),
                      if (errorMensaje != null) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.error_outline_rounded,
                              color: Color(0xFFF87171),
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                errorMensaje!,
                                style: const TextStyle(
                                  color: Color(0xFFF87171),
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _calcularArea,
                          icon: const Icon(Icons.calculate_rounded),
                          label: const Text(
                            'Calcular Área',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _emerald,
                            foregroundColor: const Color(0xFF06281E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Tarjeta de resultado
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _emerald.withValues(alpha: 0.18),
                        _cyan.withValues(alpha: 0.10),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _emerald.withValues(alpha: 0.45)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _emerald.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.check_circle_outline_rounded,
                          color: _emerald,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Resultado (Triángulo)',
                              style: TextStyle(
                                color: Color(0xFFCBD5E1),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              resultado.toStringAsFixed(2),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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