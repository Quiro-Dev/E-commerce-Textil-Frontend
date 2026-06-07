import 'package:flutter/material.dart';
import 'package:webtextil/app/constants/app_colors.dart';
import 'package:webtextil/features/products/data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key , required this.product});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Imagen del producto
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.1),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    //Se usa Imge.Network para cargar fotos reales de internet
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      //Si la imagen falla por internet, muestra un icono de repuesto
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image ,size: 50, color: Colors.grey,),
                    ),
                  ),
                ),
                if(product.isNew)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentLight,
                      borderRadius: BorderRadius.circular(4)
                    ),
                    child: const Text(
                      'NUEVO',
                      style: TextStyle( color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                  ) ,
                ),
              ],
            )
          ),

          //Detalles y precio
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.category.toUpperCase(),
                  style: const TextStyle(color: AppColors.textSecondaryLight, fontSize: 11, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis, // Si el nombre es muy largo pone "..."
                  style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //Formato de precio simple
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(color: AppColors.secondaryLight, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    // Botón pequeño para añadir al carrito
                    IconButton(
                      onPressed: (){
                        //Aqui se conecta Riverpod más adelante
                      },
                      icon: const Icon(Icons.add_shopping_cart, color: AppColors.primaryLight)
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


}