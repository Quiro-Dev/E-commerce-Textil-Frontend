import 'package:flutter/material.dart';
import 'package:webtextil/features/home/presentation/widgets/product_grid.dart';
import 'widgets/custom_navbar.dart';
import 'widgets/home_banner.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: CustomNavbar(), //Aqui se conecta la barra de navegación
      //El Drawer es el menu lateral que se abrirá en celulares
      drawer: Drawer(
        child: Center(
          child: Text('Aqui irán las categorías en celular')),
      ),
      //Se usa SingleChildScrollView para que la página pueda bajar si el contenido supera la pantalla 
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, //Alinea el titulo a la izq
          children: [
            HomeBanner(),

            // Titulo de la sección de productos
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Text(
                'Productos Destacados',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87
                  ),
                ),
            ),

            //Cuadricula de productos
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: ProductGrid(),
           ),

           const SizedBox(height: 40,)
          ],
        ),
      )
    );
  }
}