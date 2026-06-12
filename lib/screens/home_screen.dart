import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import '../widgets/barra_navegacion.dart';
import '../main.dart';
import 'producto_detalle_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _indiceNavegacion = 0;
  String? _categoriaSeleccionada;
  final TextEditingController _busquedaCtrl = TextEditingController();
  String _terminoBusqueda = '';

  List<String> get _categorias {
    final cats = productosEjemplo.map((p) => p.categoria).toSet().toList();
    return ['Todos', ...cats];
  }

  List<Producto> get _productosFiltrados {
    var lista = productosEjemplo.toList();

    if (_categoriaSeleccionada != null && _categoriaSeleccionada != 'Todos') {
      lista = lista.where((p) => p.categoria == _categoriaSeleccionada).toList();
    }

    if (_terminoBusqueda.isNotEmpty) {
      final term = _terminoBusqueda.toLowerCase();
      lista = lista.where((p) =>
        p.nombre.toLowerCase().contains(term) ||
        p.descripcion.toLowerCase().contains(term)
      ).toList();
    }

    return lista;
  }

  @override
  void dispose() {
    _busquedaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.blancoFondo,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(child: _buildContenidoPrincipal()),
          BarraNavegacion(
            indiceActual: _indiceNavegacion,
            onTap: (indice) => setState(() => _indiceNavegacion = indice),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AppBar(
      backgroundColor: AppColores.blanco,
      elevation: 0,
      scrolledUnderElevation: 1,
      title: Row(
        children: [
          const Icon(Icons.store_rounded, color: AppColores.azulPrimario, size: 26),
          const SizedBox(width: 8),
          const Text(
            'Mi Tienda',
            style: TextStyle(
              color: AppColores.textoPrimario,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColores.azulClaro,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${screenWidth.toInt()}px',
              style: const TextStyle(
                color: AppColores.azulOscuro,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined,
              color: AppColores.textoPrimario, size: 24),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  // ─── SIDEBAR (desktop) ───
  Widget _buildSidebar() {
    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: AppColores.blanco,
        boxShadow: [
          BoxShadow(
            color: AppColores.azulProfundo.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
            child: Text(
              'Categorías',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColores.textoPrimario,
                letterSpacing: -0.3,
              ),
            ),
          ),
          Divider(height: 1, color: AppColores.bordeClaro),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _categorias.length,
              itemBuilder: (context, index) {
                final categoria = _categorias[index];
                final esSeleccionado = _categoriaSeleccionada == categoria ||
                    (_categoriaSeleccionada == null && index == 0);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  child: Material(
                    color: esSeleccionado ? AppColores.azulClaro : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() {
                          _categoriaSeleccionada =
                              categoria == 'Todos' ? null : categoria;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        child: Row(
                          children: [
                            Icon(
                              _getIconoCategoria(categoria),
                              size: 20,
                              color: esSeleccionado
                                  ? AppColores.azulPrimario
                                  : AppColores.textoSecundario,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                categoria,
                                style: TextStyle(
                                  fontWeight: esSeleccionado
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: esSeleccionado
                                      ? AppColores.azulOscuro
                                      : AppColores.textoPrimario,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            if (esSeleccionado)
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: AppColores.azulPrimario,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconoCategoria(String categoria) {
    switch (categoria) {
      case 'Todos':
        return Icons.grid_view_rounded;
      case 'Electrónica':
        return Icons.devices_rounded;
      case 'Fotografía':
        return Icons.camera_alt_rounded;
      case 'Accesorios':
        return Icons.headphones_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  Widget _buildContenidoEscritorio() {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBarraBusqueda(),
            const SizedBox(height: 24),
            _buildEncabezado(),
            const SizedBox(height: 28),
            const Text(
              'Productos Destacados',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColores.textoPrimario,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 16),
            _buildGridProductos(),
          ],
        ),
      ),
    );
  }

  Widget _buildContenidoPrincipal() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 900) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSidebar(),
              _buildContenidoEscritorio(),
            ],
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBarraBusqueda(),
              const SizedBox(height: 20),
              _buildEncabezado(),
              const SizedBox(height: 24),
              _buildCategorias(),
              const SizedBox(height: 24),
              const Text(
                'Productos Destacados',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColores.textoPrimario,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 16),
              _buildGridProductos(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBarraBusqueda() {
    return Container(
      decoration: BoxDecoration(
        color: AppColores.blanco,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColores.sombra,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _busquedaCtrl,
        onChanged: (val) => setState(() => _terminoBusqueda = val),
        decoration: InputDecoration(
          hintText: 'Buscar productos...',
          hintStyle: const TextStyle(
            color: AppColores.textoDeshabilitado,
            fontSize: 15,
          ),
          prefixIcon: const Icon(Icons.search_rounded,
              color: AppColores.textoSecundario, size: 22),
          suffixIcon: _terminoBusqueda.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded,
                      color: AppColores.textoSecundario, size: 20),
                  onPressed: () {
                    _busquedaCtrl.clear();
                    setState(() => _terminoBusqueda = '');
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ─── BANNERS ───
  Widget _buildEncabezado() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                Expanded(child: _buildBannerPrincipal()),
                const SizedBox(width: 16),
                Expanded(child: _buildBannerSecundario()),
              ],
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            children: [
              _buildBannerPrincipal(),
              const SizedBox(height: 12),
              _buildBannerSecundario(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBannerPrincipal() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2C5F8A), AppColores.azulPrimario],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColores.azulOscuro.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Círculos decorativos
          Positioned(
            right: -20,
            top: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Positioned(
            left: -10,
            bottom: -20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '¡Ofertas de\nTemporada!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Hasta 50% OFF',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColores.azulOscuro,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: Size.zero,
                  ),
                  child: const Text('Ver ofertas',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: Icon(
              Icons.local_offer_rounded,
              size: 70,
              color: Colors.white.withOpacity(0.15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerSecundario() {
    final ancho = MediaQuery.of(context).size.width;
    return Container(
      height: ancho > 600 ? 150 : 100,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF5E1CC), Color(0xFFFEF3E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColores.naranjaAcento.withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: -10,
            bottom: -10,
            child: Icon(
              Icons.local_shipping_rounded,
              size: 80,
              color: AppColores.naranjaAcento.withOpacity(0.15),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColores.naranjaAcento.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.local_shipping_rounded,
                      size: 28, color: AppColores.naranjaAcento),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Envío Gratis',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: Color(0xFF8B5E3C),
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'En compras +\$50',
                      style: TextStyle(
                        color: Color(0xFFB8825A),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── CATEGORÍAS (mobile) ───
  Widget _buildCategorias() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categorias.length,
        itemBuilder: (context, index) {
          final categoria = _categorias[index];
          final esSeleccionado = _categoriaSeleccionada == categoria ||
              (_categoriaSeleccionada == null && index == 0);
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Material(
              color: esSeleccionado ? AppColores.azulPrimario : AppColores.blanco,
              borderRadius: BorderRadius.circular(20),
              elevation: esSeleccionado ? 3 : 0,
              shadowColor: AppColores.azulPrimario.withOpacity(0.3),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  setState(() {
                    _categoriaSeleccionada =
                        categoria == 'Todos' ? null : categoria;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: esSeleccionado
                        ? null
                        : Border.all(color: AppColores.bordeClaro),
                  ),
                  child: Text(
                    categoria,
                    style: TextStyle(
                      color: esSeleccionado
                          ? Colors.white
                          : AppColores.textoPrimario,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── GRID ───
  Widget _buildGridProductos() {
    return LayoutBuilder(
      builder: (context, constraints) {
        int columnas;
        double childAspectRatio;

        if (constraints.maxWidth >= 1200) {
          columnas = 4;
          childAspectRatio = 0.72;
        } else if (constraints.maxWidth >= 900) {
          columnas = 3;
          childAspectRatio = 0.72;
        } else if (constraints.maxWidth >= 600) {
          columnas = 3;
          childAspectRatio = 0.68;
        } else {
          columnas = 2;
          childAspectRatio = 0.62;
        }

        if (_productosFiltrados.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  Icon(Icons.search_off_rounded,
                      size: 64, color: AppColores.textoDeshabilitado),
                  const SizedBox(height: 16),
                  const Text(
                    'Sin resultados',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColores.textoSecundario,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Intenta con otro término de búsqueda',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColores.textoDeshabilitado,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnas,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: _productosFiltrados.length,
          itemBuilder: (context, index) {
            final producto = _productosFiltrados[index];
            return ProductoCard(
              producto: producto,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductoDetalleScreen(producto: producto),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
