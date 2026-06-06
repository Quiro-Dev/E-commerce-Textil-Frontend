import 'package:flutter/material.dart';
import 'package:webtextil/app/constants/app_colors.dart';
import 'package:webtextil/shared/responsive/responsiveLayout.dart';

class HomeBanner extends StatelessWidget{
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = ResponsiveLayout.isDesktop(context);

    //Se define la altura del banner: 400 px en pc y 300 en mobile
    double bannerHeight = isDesktop ? 400 : 300;

    return Container(
      width: double.infinity,
      height: bannerHeight,
      //Decoración con bordes redondeados sutiles y fondo oscuro/claro segun el tema
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? AppColors.surfaceLight
            : AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.all(16), // Margen para que no pegue a los bordes de la pantalla
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16), //Corta el contenido si sobresale
        child:  isDesktop ? _buildDesktopBanner(context) : _buildMobileBanner(context),
      ),
    );
  }

  //Diseño para escritorio
  Widget _buildDesktopBanner(BuildContext context){
    return Row(
      children: [
        //Mitad izquierda: textos y boton
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTag(), //Etiqueta de "Nueva colección"
                const SizedBox(height: 16),
                _buildHeading(isDesktop: true),
                const SizedBox(height: 24),
                _buildCTAButton(),
              ],
            ),
            )
          ),

        //Mitad derecha: Espacio para la foto del producto
        Expanded(
          flex: 1,
          child: Container(
            color: AppColors.primaryLight.withValues(alpha: 0.2), //Simulador de imagen con un fondo colorido
            child: const Center(
              child: Icon(
                Icons.bed_outlined,
                size: 80,
                color: AppColors.primaryDark,
              ),
            ),
          ),
        ),
      ],
    );
  }

   
  //Diseño para móviles
  Widget _buildMobileBanner(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTag(),
          const SizedBox(height: 12),
          _buildHeading(isDesktop: false),
          const SizedBox(height: 16),
          _buildCTAButton(),
        ],
      ),
    );
  }

  //Widgets auxiliares para no repetir código

  //La pequeña etiqueta superior
  Widget _buildTag(){
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'NUEVA COLECCIÓN',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: 1
        ),
      ),
    );
  }

  //El titulo principal
  Widget _buildHeading({required bool isDesktop}){
    return Text(
      'Suavidad y Confort\nPara tu hogar',
      style: TextStyle(
        fontSize: isDesktop ? 36 : 24,
        fontWeight: FontWeight.bold,
        height: 1.2,
        ),
    );
  }

  //El boton de acción (Comprar ahora)
  Widget _buildCTAButton(){
    return ElevatedButton(
      onPressed: (){},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryLight, 
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8)
        ),
        elevation: 2
      ),
      child: const Text(
        'Ver Catálogo'
        )
      );
  }



}