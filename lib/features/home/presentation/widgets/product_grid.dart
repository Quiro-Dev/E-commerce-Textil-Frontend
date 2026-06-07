import 'package:flutter/material.dart';
import 'package:webtextil/features/home/presentation/widgets/product_card.dart';
import 'package:webtextil/features/products/data/models/product_model.dart';
import 'package:webtextil/shared/responsive/responsiveLayout.dart';

class ProductGrid extends StatelessWidget{
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    //Determinamos cuantas columnas mostrar segun el ancho de la pantalla
    int columns;
    if(ResponsiveLayout.isDesktop(context)){
      columns = 4; //En PC mostramos 4 productos en fila
    } else if(ResponsiveLayout.isTablet(context)){
      columns = 3;
    } else {
      columns = 2;
    } 

    // 📐 Calculamos la proporción (Ancho / Alto) de las tarjetas según el dispositivo
    // En celular las columnas son más estrechas, así que les damos un poquito más de aire vertical (0.72)
    double aspectRatio = ResponsiveLayout.isMobile(context) ? 0.72 : 0.78;

    return GridView.builder(
      //Buena paractica para los grids dentro de scrolls
      //Le dice al Grid que ocupe solo el espacio que necesitan sus elementos, no el infinito
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(), //Desactivamos el scroll propio del Grid para que use el scroll general

      itemCount: mockProducts.length, //Cantidad de productos en nuestra lista de productos

      //El Delegate es el encargado de la geometria del grid
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,      //Numero de columnas que calculamos arriba
        crossAxisSpacing: 16,         //Espacio horizontal entre tarjetas(en pixeles)
        mainAxisSpacing: 16,          //Espacio vertical entre filas (en pixeles)
        childAspectRatio: aspectRatio,//La proporcion que explicamos arriba
      ),

      //Este metodo dibuja cada tarjeta una por una
      itemBuilder: (context, index){
        final product = mockProducts[index];
        return ProductCard(product: product);
      }
    );
  }


}