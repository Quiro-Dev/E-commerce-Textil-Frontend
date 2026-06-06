import 'package:flutter/material.dart';
import 'package:webtextil/app/constants/app_colors.dart';
import 'package:webtextil/shared/responsive/responsiveLayout.dart';

class CustomNavbar extends StatelessWidget implements PreferredSizeWidget{
  const CustomNavbar({super.key});

  @override
  Widget build(BuildContext context){
    //Se detecta si la pantalla es escritorio o no
    bool isDesktop = ResponsiveLayout.isDesktop(context);

    return AppBar(
      // Si es escritorio, es falso (oculta la hamburguesa). Si es móvil, es verdadero (la muestra).
      automaticallyImplyLeading: !isDesktop,
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? AppColors.surfaceLight
          : AppColors.surfaceDark,
      elevation: 0.5, //Una linea sutil abajo de la barra
      iconTheme: IconThemeData(
        color: Theme.of(context).brightness == Brightness.light
            ? AppColors.textPrimaryLight
            : AppColors.textPrimaryDark,
      ),

      // Si es móvil, Flutter pone el botón de menú automáticamente si agregamos un Drawer
      title: isDesktop ? _buildDesktopNavbar(context) : _buildMobileNavbar(context),
      actions: isDesktop
        ? null // En escritorio las acciones ya están dentro del diseño de arriba
        : [
          //En movil, dejamos el carrito visible a la derecha
          IconButton(
            onPressed:(){},
            icon: const Icon(Icons.shopping_cart_outlined)
            ),
        ],
    );
  }

  Widget _buildDesktopNavbar(BuildContext context){
    return Row(
      children: [
        // 1. Logo de la tienda
        Text(
          'WEB TEXTIL',
          style: TextStyle(
            color: AppColors.primaryLight,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(width: 40), //Espacio entre el logo y los links

        // 2. Links de navegación (CATEGORÍAS)
        _navbarLink('Inicio', isActive: true),
        _navbarLink('Sabanas'),
        _navbarLink('Toallas'),
        _navbarLink('Cobijas'),

        const Spacer(), //Esto empuja todo lo quesigue hacia la extrema derecha 

        // 3. Iconos de acción (Buscador, Cuenta, Carrito)
        IconButton(
          onPressed: (){},
          icon: const Icon(Icons.search)
          ),
        IconButton(
          onPressed: (){},
          icon: Icon(Icons.person_outline)
          ),

          //Botón del carrito con estilo llamativo (Color secundario de la paleta)
          Stack(
            children: [
              IconButton(
                onPressed: (){},
                icon: Icon(Icons.shopping_cart_outlined),
              ),

              //Un puntito indicador de simular que hay productos
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.secondaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Text('', style: TextStyle(fontSize: 8)),
                ),
              )
            ],
          )
      ],
    );
  }

  //Diseño para celulares
  Widget _buildMobileNavbar(BuildContext context){
    return const Text(
      'WEB TEXTIL',
      style: TextStyle(
        color: AppColors.primaryLight,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    );
  }

  //Widget auxiliar para no repetir código en los links de escritorio
  Widget _navbarLink(String title, {bool isActive = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextButton(
        onPressed: (){},
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? AppColors.secondaryLight : AppColors.textSecondaryLight,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        )
        ),
      );
  }

  //Como implementamos 'PreferredSizeWidget', Flutter nos obliga a definir la altura de la barra
  @override 
  Size get preferredSize => const Size.fromHeight(60.0);
}