import 'package:flutter/material.dart';
import '../main.dart';

class ProductoImagen extends StatelessWidget {
  final String imagenUrl;
  final double? width;
  final double? height;
  final double iconSize;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const ProductoImagen({
    super.key,
    required this.imagenUrl,
    this.width,
    this.height,
    this.iconSize = 48,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: FadeInImage(
        width: width,
        height: height,
        fit: fit,
        image: NetworkImage(imagenUrl),
        placeholder: const NetworkImage(
          'https://via.placeholder.com/400/83B0E1/FFFFFF?text=...',
        ),
        placeholderFit: BoxFit.cover,
        imageErrorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
        fadeInDuration: const Duration(milliseconds: 400),
        fadeOutDuration: const Duration(milliseconds: 200),
      ),
    );
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColores.azulClaro,
            AppColores.azulHielo,
          ],
        ),
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Container(
          width: iconSize * 1.6,
          height: iconSize * 1.6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColores.blanco.withOpacity(0.5),
          ),
          child: Icon(
            _getIcono(imagenUrl),
            size: iconSize,
            color: AppColores.azulPrimario.withOpacity(0.6),
          ),
        ),
      ),
    );
  }

  IconData _getIcono(String tipo) {
    switch (tipo) {
      case 'laptop':
        return Icons.laptop_mac_rounded;
      case 'headphones':
        return Icons.headphones_rounded;
      case 'watch':
        return Icons.watch_rounded;
      case 'camera':
        return Icons.camera_alt_rounded;
      case 'keyboard':
        return Icons.keyboard_rounded;
      case 'mouse':
        return Icons.mouse_rounded;
      default:
        return Icons.shopping_bag_rounded;
    }
  }
}
