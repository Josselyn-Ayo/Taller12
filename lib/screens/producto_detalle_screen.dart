import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../main.dart';
import '../widgets/producto_imagen.dart';

class ProductoDetalleScreen extends StatefulWidget {
  final Producto producto;

  const ProductoDetalleScreen({
    super.key,
    required this.producto,
  });

  @override
  State<ProductoDetalleScreen> createState() => _ProductoDetalleScreenState();
}

class _ProductoDetalleScreenState extends State<ProductoDetalleScreen>
    with SingleTickerProviderStateMixin {
  bool _esFavorito = false;
  int _cantidad = 1;
  late AnimationController _animController;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _agregarAlCarrito() {
    final producto = widget.producto;
    final total = producto.precioConDescuento * _cantidad;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '$_cantidad x ${producto.nombre} — \$${total.toStringAsFixed(2)}',
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColores.verdeExito,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final producto = widget.producto;

    return Scaffold(
      backgroundColor: AppColores.blancoFondo,
      body: Column(
        children: [
          // ─── SECCIÓN IMAGEN ───
          SizedBox(
            height: 330,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
                children: [
                  // Imagen del producto + fondo decorativo
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(32),
                    ),
                    child: Stack(
                      children: [
                        // Imagen real del producto
                        ProductoImagen(
                          imagenUrl: producto.imagenUrl,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          iconSize: 90,
                        ),
                        // Overlay decorativo con círculos sutiles
                        CustomPaint(
                          painter: _CirculoDecorativoPainter(),
                          child: const SizedBox.expand(),
                        ),
                      ],
                    ),
                  ),

                  // Overlay superior
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 100,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColores.azulProfundo.withOpacity(0.15),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Botón volver
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 8,
                    left: 16,
                    child: _buildBotonRedondo(
                      icono: Icons.arrow_back_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),

                  // Badge descuento
                  if (producto.descuento != null)
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 60,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE05555), Color(0xFFF26B6B)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppColores.rojoDescuento.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_offer_rounded,
                                color: Colors.white, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              '-${producto.descuento!.toInt()}% OFF',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // Favorito
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 8,
                    right: 16,
                    child: _buildBotonRedondo(
                      icono: _esFavorito
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: _esFavorito ? AppColores.rojoDescuento : null,
                      onTap: () =>
                          setState(() => _esFavorito = !_esFavorito),
                    ),
                  ),

                  // FAB "Agregar al carrito"
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton.extended(
                      onPressed: _agregarAlCarrito,
                      backgroundColor: AppColores.azulPrimario,
                      foregroundColor: Colors.white,
                      elevation: 6,
                      highlightElevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      icon: const Icon(Icons.shopping_bag_rounded, size: 20),
                      label: const Text(
                        'Agregar',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ─── SECCIÓN INFO ───
          Expanded(
            child: FadeTransition(
              opacity: _fadeIn,
              child: SlideTransition(
                position: _slideUp,
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColores.blanco,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Categoría + rating
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColores.azulClaro,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  producto.categoria,
                                  style: const TextStyle(
                                    color: AppColores.azulOscuro,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              _buildEstrellas(4.7),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // Nombre
                          Text(
                            producto.nombre,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: AppColores.textoPrimario,
                              letterSpacing: -0.5,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Precio
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '\$${producto.precioConDescuento.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: AppColores.verdeExito,
                                ),
                              ),
                              if (producto.descuento != null) ...[
                                const SizedBox(width: 10),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '\$${producto.precio.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      color: AppColores.textoDeshabilitado,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColores.rojoClaro,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Ahorras \$${(producto.precio - producto.precioConDescuento).toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: AppColores.rojoDescuento,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Cantidad
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColores.blancoFondo,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColores.bordeClaro),
                            ),
                            child: Row(
                              children: [
                                const Text(
                                  'Cantidad',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColores.textoPrimario,
                                  ),
                                ),
                                const Spacer(),
                                _buildBtnCantidad(
                                  icon: Icons.remove_rounded,
                                  onTap: () {
                                    if (_cantidad > 1) {
                                      setState(() => _cantidad--);
                                    }
                                  },
                                ),
                                const SizedBox(width: 20),
                                Text(
                                  '$_cantidad',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColores.textoPrimario,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                _buildBtnCantidad(
                                  icon: Icons.add_rounded,
                                  onTap: () =>
                                      setState(() => _cantidad++),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),

                          // Descripción
                          const Text(
                            'Descripción',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColores.textoPrimario,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${producto.descripcion}. Este producto de alta calidad ofrece un rendimiento excepcional y está diseñado para satisfacer las necesidades más exigentes. Incluye garantía de 1 año y soporte técnico especializado.',
                            style: const TextStyle(
                              fontSize: 14.5,
                              color: AppColores.textoSecundario,
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Botón comprar
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _agregarAlCarrito,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColores.azulPrimario,
                                foregroundColor: Colors.white,
                                elevation: 4,
                                shadowColor:
                                    AppColores.azulPrimario.withOpacity(0.4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.shopping_bag_rounded,
                                        size: 20),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Comprar — \$${(producto.precioConDescuento * _cantidad).toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildBotonRedondo({
    required IconData icono,
    required VoidCallback onTap,
    Color? color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColores.blanco.withOpacity(0.95),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColores.sombra,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icono, size: 20),
        color: color ?? AppColores.textoPrimario,
        onPressed: onTap,
        splashRadius: 20,
        padding: const EdgeInsets.all(10),
        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
      ),
    );
  }

  Widget _buildBtnCantidad({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColores.blanco,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColores.azulMedio, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColores.azulMedio.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: AppColores.azulOscuro, size: 22),
      ),
    );
  }

  Widget _buildEstrellas(double rating) {
    final estrellasLlenas = rating.floor();
    final tieneMedia = (rating - estrellasLlenas) >= 0.5;
    return Row(
      children: [
        ...List.generate(estrellasLlenas, (_) {
          return const Icon(Icons.star_rounded,
              size: 18, color: Color(0xFFF0A04B));
        }),
        if (tieneMedia)
          const Icon(Icons.star_half_rounded,
              size: 18, color: Color(0xFFF0A04B)),
        ...List.generate(5 - estrellasLlenas - (tieneMedia ? 1 : 0), (_) {
          return Icon(Icons.star_rounded,
              size: 18, color: AppColores.bordeClaro);
        }),
        const SizedBox(width: 6),
        Text(
          '$rating',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColores.textoSecundario,
          ),
        ),
      ],
    );
  }

}

class _CirculoDecorativoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = AppColores.azulMedio.withOpacity(0.12)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.15),
      80,
      paint1,
    );
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.8),
      55,
      paint1,
    );

    final paint2 = Paint()
      ..color = AppColores.azulPrimario.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.75, size.height * 0.85),
      65,
      paint2,
    );
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.2),
      40,
      paint2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
