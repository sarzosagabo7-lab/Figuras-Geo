import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0; // 0 = Triángulo, 1 = Círculo, 2 = Rectángulo

  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();
  final TextEditingController radio = TextEditingController();

  double resultado = 0;
  String? error;

  // Paleta oscura moderna
  static const Color _fondoApp = Color(0xFF0B1120);
  static const Color _superficieTarjeta = Color(0xFF111827);
  static const Color _rellenoCampo = Color(0xFF1E293B);
  static const Color _bordeSutil = Color(0xFF283548);
  static const Color _textoPrincipal = Color(0xFFF8FAFC);
  static const Color _textoSecundario = Color(0xFF94A3B8);
  static const Color _tarjetaError = Color(0xFF2A1418);
  static const Color _bordeError = Color(0xFFF87171);
  static const Color _textoError = Color(0xFFFCA5A5);

  @override
  void dispose() {
    base.dispose();
    altura.dispose();
    radio.dispose();
    super.dispose();
  }

  void _cambiarPagina(int nuevoIndice) {
    setState(() {
      pagina = nuevoIndice;
      resultado = 0;
      error = null;
    });
  }

  void _limpiarCampos() {
    setState(() {
      base.clear();
      altura.clear();
      radio.clear();
      resultado = 0;
      error = null;
    });
  }

  (double?, double?) _leerBaseAltura() {
    final double? b = double.tryParse(base.text.trim());
    final double? h = double.tryParse(altura.text.trim());
    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() => error = 'Ingresa Base y Altura mayores que 0.');
      return (null, null);
    }
    return (b, h);
  }

  double? _leerRadio() {
    final double? r = double.tryParse(radio.text.trim());
    if (r == null || r <= 0) {
      setState(() => error = 'Ingresa un Radio mayor que 0.');
      return null;
    }
    return r;
  }

  void _calcularArea() {
    setState(() => error = null);

    if (pagina == 0) {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = (b * h) / 2);
    } else if (pagina == 1) {
      final double? r = _leerRadio();
      if (r == null) return;
      setState(() => resultado = pi * pow(r, 2));
    } else {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = b * h);
    }
  }

  void _calcularPerimetro() {
    setState(() => error = null);

    if (pagina == 0) {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      // Asume triángulo rectángulo con base y altura como catetos.
      final double hipotenusa = sqrt((b * b) + (h * h));
      setState(() => resultado = b + h + hipotenusa);
    } else if (pagina == 1) {
      final double? r = _leerRadio();
      if (r == null) return;
      setState(() => resultado = 2 * pi * r);
    } else {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = 2 * (b + h));
    }
  }

  String _nombreFigura() {
    switch (pagina) {
      case 0:
        return "Triángulo";
      case 1:
        return "Círculo";
      default:
        return "Rectángulo";
    }
  }

  Color _colorFigura() {
    switch (pagina) {
      case 0:
        return const Color(0xFF10B981); // Esmeralda
      case 1:
        return const Color(0xFF06B6D4); // Cian
      default:
        return const Color(0xFF818CF8); // Índigo luminoso
    }
  }

  IconData _iconoFigura() {
    switch (pagina) {
      case 0:
        return Icons.change_history_rounded;
      case 1:
        return Icons.circle_outlined;
      default:
        return Icons.rectangle_outlined;
    }
  }

  Widget _campoNumerico({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color accentColor,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      ],
      style: const TextStyle(color: _textoPrincipal, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: _textoSecundario),
        hintStyle: const TextStyle(color: Color(0xFF64748B)),
        prefixIcon: Icon(icon, color: accentColor),
        filled: true,
        fillColor: _rellenoCampo,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _bordeSutil),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: accentColor, width: 1.8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String figuraActual = _nombreFigura();
    final Color colorActual = _colorFigura();
    final IconData iconoActual = _iconoFigura();

    return Scaffold(
      backgroundColor: _fondoApp,
      appBar: AppBar(
        backgroundColor: _superficieTarjeta,
        foregroundColor: _textoPrincipal,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: colorActual.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(iconoActual, color: colorActual, size: 20),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                '${widget.title} · $figuraActual',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _limpiarCampos,
            tooltip: 'Limpiar campos',
            icon: const Icon(Icons.refresh_rounded, color: _textoSecundario),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _superficieTarjeta,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _bordeSutil),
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
                            Icon(iconoActual, color: colorActual, size: 24),
                            const SizedBox(width: 10),
                            Text(
                              figuraActual,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: colorActual,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: colorActual.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.straighten_rounded,
                                    size: 14,
                                    color: _textoSecundario,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Medidas',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: _textoSecundario,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        if (pagina == 1) ...[
                          _campoNumerico(
                            controller: radio,
                            label: "Radio",
                            hint: "Ej. 6",
                            icon: Icons.radio_button_unchecked_rounded,
                            accentColor: colorActual,
                          ),
                        ] else ...[
                          _campoNumerico(
                            controller: base,
                            label: "Base",
                            hint: "Ej. 10",
                            icon: Icons.straighten_rounded,
                            accentColor: colorActual,
                          ),
                          const SizedBox(height: 12),
                          _campoNumerico(
                            controller: altura,
                            label: "Altura",
                            hint: "Ej. 5",
                            icon: Icons.height_rounded,
                            accentColor: colorActual,
                          ),
                        ],
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: colorActual,
                                  foregroundColor: const Color(0xFF07111A),
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(vertical: 13),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: _calcularArea,
                                icon: const Icon(Icons.square_foot_rounded, size: 20),
                                label: const Text(
                                  'Área',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: colorActual,
                                  side: BorderSide(color: colorActual, width: 1.4),
                                  padding: const EdgeInsets.symmetric(vertical: 13),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: _calcularPerimetro,
                                icon: const Icon(Icons.border_outer_rounded, size: 20),
                                label: const Text(
                                  'Perímetro',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: error != null
                          ? null
                          : LinearGradient(
                              colors: [
                                colorActual.withValues(alpha: 0.18),
                                _superficieTarjeta,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      color: error != null ? _tarjetaError : _superficieTarjeta,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: error != null
                            ? _bordeError
                            : colorActual.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: (error != null ? _bordeError : colorActual)
                                .withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            error != null
                                ? Icons.error_outline_rounded
                                : Icons.analytics_outlined,
                            color: error != null ? _bordeError : colorActual,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                error != null
                                    ? 'Aviso'
                                    : 'Resultado ($figuraActual)',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: error != null ? _textoError : _textoSecundario,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                error ?? resultado.toStringAsFixed(2),
                                style: TextStyle(
                                  fontSize: error != null ? 15 : 25,
                                  fontWeight: FontWeight.w800,
                                  color: error != null ? _textoError : _textoPrincipal,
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
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        backgroundColor: _superficieTarjeta,
        selectedItemColor: colorActual,
        unselectedItemColor: _textoSecundario,
        type: BottomNavigationBarType.fixed,
        onTap: _cambiarPagina,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history_rounded),
            label: "Triángulo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "Círculo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rectangle_outlined),
            label: "Rectángulo",
          ),
        ],
      ),
    );
  }
}