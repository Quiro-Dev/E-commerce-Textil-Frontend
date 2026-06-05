import 'package:flutter/material.dart';
import 'package:webtextil/features/home/presentation/widgets/custom_navbar.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return const Scaffold(
      appBar: CustomNavbar(), //Aqui se conecta la barra de navegación
      //El Drawer es el menu lateral que se abrirá en celulares
      drawer: Drawer(
        child: Center(
          child: Text('Aqui irán las categorías en celular'),
        ),
      ),
      body: Center(
        child: Text('Contenido principal del E-commerce'),
      ),
    );
  }
}