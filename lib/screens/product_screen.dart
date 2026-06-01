import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../entities/product.dart';


List<Product> products = [];


class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});


  @override
  State<ProductScreen> createState() => _ProductScreenState();
}


class _ProductScreenState extends State<ProductScreen> {


  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text("Productos"),
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nombre",
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Descripcion",
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Precio",
              ),
            ),


            SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {


                Product nuevoProducto = Product(
                  name: nameController.text,
                  description: descriptionController.text,
                  price: double.parse(priceController.text),
                );


                setState(() {
                  products.add(nuevoProducto);
                });


                nameController.clear();
                descriptionController.clear();
                priceController.clear();


              },
              child: Text("Agregar"),
            ),


            SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {


                context.go('/result');


              },
              child: Text("Calcular"),
            ),


          ],
        ),
      ),
    );
  }
}
