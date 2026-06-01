import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../entities/user.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {


  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


  List<User> users = [


    User(
      name: "Agus",
      email: "agus@gmail.com",
      password: "1234",
    ),


    User(
      name: "Agus77",
      email: "agus77@gmail.com",
      password: "7777",
    ),


  ];


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Email",
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Contraseña",
              ),
            ),


            SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {


                bool encontrado = false;


                for (User u in users) {


                  if (
                    u.email == emailController.text &&
                    u.password == passwordController.text
                  ) {


                    encontrado = true;


                  }


                }


                if (encontrado) {


                  context.go('/products');


                } else {


                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Datos incorrectos"),
                    ),
                  );


                }


              },
              child: Text("Ingresar"),
            ),


          ],
        ),
      ),
    );
  }
}
