import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Inicio(),
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('APP Login Firebase')),
      body: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://plus.unsplash.com/premium_photo-1707353402003-effbc48c547d?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Zm9uZG8lMjBkZSUyMHBhbnRhbGxhJTIwZGUlMjBnYXRvfGVufDB8fDB8fHww&fm=jpg&q=60&w=3000',
          ),
          fit: BoxFit.cover,
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Titulo(),
          CampoUser(),
          CampoPass(),
          const SizedBox(height: 100.0),
          BotonEntrar(),
        ],
      ),
    );
  }
}

Widget Titulo() {
  return Container(
    child: Center(
      child: Text(
        "Login firebase",
        style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ), // ) Cierra Text
    ), // ) Cierra Center
  );
}

Widget CampoUser() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 35.0, vertical: 25.0),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Usuario',
        fillColor: const Color.fromARGB(255, 238, 236, 236),
        filled: true,
      ),
    ),
  );
}

Widget CampoPass() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 35.0, vertical: 25.0),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Contraseña',
        fillColor: const Color.fromARGB(255, 238, 236, 236),
        filled: true,
      ),
    ),
  );
}

Widget BotonEntrar() {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 213, 210, 210),
    ),
    onPressed: () {},
    child: const Text(
      "Entrar",
      style: TextStyle(fontSize: 20, color: Color.fromARGB(255, 22, 22, 21)),
    ),
  );
}
