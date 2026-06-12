import 'package:flutter/material.dart';
import '../main.dart';

class BarraNavegacion extends StatelessWidget {
  final int indiceActual;
  final Function(int) onTap;

  const BarraNavegacion({
    super.key,
    required this.indiceActual,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: AppColores.blanco,
        boxShadow: [
          BoxShadow(
            color: AppColores.sombra,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildBotonNav(0, Icons.home_rounded, 'Inicio'),
          _buildBotonNav(1, Icons.search_rounded, 'Buscar'),
          _buildBotonNav(2, Icons.favorite_rounded, 'Favoritos'),
          _buildBotonNav(3, Icons.shopping_bag_rounded, 'Carrito'),
          _buildBotonNav(4, Icons.person_rounded, 'Perfil'),
        ],
      ),
    );
  }

  Widget _buildBotonNav(int indice, IconData icono, String label) {
    final bool estaActivo = indice == indiceActual;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(indice),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: estaActivo
                    ? AppColores.azulClaro.withOpacity(0.7)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icono,
                color: estaActivo
                    ? AppColores.azulPrimario
                    : AppColores.textoSecundario,
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: estaActivo
                    ? AppColores.azulPrimario
                    : AppColores.textoSecundario,
                fontSize: 10,
                fontWeight: estaActivo ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
