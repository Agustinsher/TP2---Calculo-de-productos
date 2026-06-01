import 'package:flutter/material.dart';
import '../entities/product.dart';
import 'product_screen.dart';


class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});


  @override
  Widget build(BuildContext context) {


    Product masCaro = products[0];
    Product masBarato = products[0];


    double total = 0;


    for (Product p in products) {


      if (p.price > masCaro.price) {
        masCaro = p;
      }


      if (p.price < masBarato.price) {
        masBarato = p;
      }


      total = total + p.price;


    }


    double promedio = total / products.length;


    return Scaffold(
      appBar: AppBar(
        title: Text("Resultados"),
      ),


      body: Column(
        children: [


          SizedBox(height: 20),


          Text("Producto mas caro"),
          Text(masCaro.name),
          Text(masCaro.description),
          Text("${masCaro.price}"),


          SizedBox(height: 20),


          Text("Producto mas barato"),
          Text(masBarato.name),
          Text(masBarato.description),
          Text("${masBarato.price}"),


          SizedBox(height: 20),


          Text("Promedio"),
          Text("$promedio"),


          SizedBox(height: 20),


          Text("Todos los productos"),


          Expanded( //Permite desplazarse hacia arriba y abajo cuando hay muchos productos
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {


                Product p = products[index];


                return ListTile(
                  title: Text(p.name),
                  subtitle: Text(p.description),
                  trailing: Text("${p.price}"),
                );


              },
            ),
          ),


        ],
      ),
    );
  }
}
