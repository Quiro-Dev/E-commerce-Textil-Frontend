import 'package:flutter/material.dart';
import 'widgets/custom_navbar.dart';
import 'widgets/home_banner.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return const Scaffold(
      appBar: CustomNavbar(), //Aqui se conecta la barra de navegación
      //El Drawer es el menu lateral que se abrirá en celulares
      drawer: Drawer(
        child: Center(
          child: Text('Aqui irán las categorías en celular')),
      ),
      //Se usa SingleChildScrollView para que la página pueda bajar si el contenido supera la pantalla 
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HomeBanner(),
          ],
        ),
      )
    );
  }
}