import 'package:flutter/material.dart';

void main() => runApp(AppInmobiliaria());

class AppInmobiliaria extends StatelessWidget {
  const AppInmobiliaria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Inmobiliaria",
      home: Casas(),



    );
  }
} // Fin clase AppInmobiliaria

class Casas extends StatelessWidget {
  const Casas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
        title: const Text(
          'Inmobiliaria Diego',
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.house, color: Color.fromARGB(255, 0, 0, 0)),
          onPressed: () {
            // Acción de la cámara
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              // Acción del corazón
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Color.fromARGB(255, 0, 0, 0)),
            onPressed: () {
              // Acción del lápiz
            },
          ),
        ],
      ),

body: ListView(
  padding: const EdgeInsets.all(16.0),
  children: [
    // --- ELEMENTO 1 ---
    Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.blue.shade50,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.blue,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: const Text('Casas en Venta', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Casas que puedes comprar'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Abriendo Perfil...'), duration: Duration(seconds: 1)),
          );
        },
      ),
    ),

    // --- ELEMENTO 2 ---
    Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.deepPurple.shade50,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.deepPurple,
          child: Icon(Icons.settings, color: Colors.white),
        ),
        title: const Text('Casas en Renta', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Casas que puedes rentar'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cargando Ajustes...'), backgroundColor: Colors.deepPurple),
          );
        },
      ),
    ),

    // --- ELEMENTO 3 ---
    Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.orange.shade50,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.orange,
          child: Icon(Icons.star, color: Colors.white),
        ),
        title: const Text('Creditos', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Tus creditos aprobados'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Mostrando Favoritos'), backgroundColor: Colors.orange),
          );
        },
      ),
    ),

    // --- ELEMENTO 4 ---
    Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.red.shade50,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.redAccent,
          child: Icon(Icons.logout, color: Colors.white),
        ),
        title: const Text('Vendedores', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
        subtitle: const Text('Nuestros vendedores aprobados'),
        trailing: const Icon(Icons.exit_to_app, color: Colors.red),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cerrando sesión...'), backgroundColor: Colors.redAccent),
          );
        },
      ),
    ),
  ],
),

    );
  }
}