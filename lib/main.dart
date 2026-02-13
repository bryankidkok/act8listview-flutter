import 'package:flutter/material.dart';

void main() => runApp(AppAeropuerto());

class AppAeropuerto extends StatelessWidget {
  const AppAeropuerto({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aeropuerto',
      home: Aviones(),
    );
  }
}

class Aviones extends StatelessWidget {
  const Aviones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Aeropuerto Aviones',
          style: TextStyle(color: Color.fromARGB(255, 0, 187, 255)),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        leading: const Icon(
          Icons.airplanemode_active,
          color: Color.fromARGB(255, 0, 225, 255),
        ),
        actions: const [
          Icon(Icons.airplanemode_active, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.flight, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      // --- CUERPO ACTUALIZADO ---
      body: ListView(
        padding: const EdgeInsets.all(10.0),
        children: [
          crearTarjeta('Boeing 747', 'Reina de los Cielos', Colors.blue),
          crearTarjeta('Airbus A380', 'Gigante de dos pisos', Colors.cyan),
          crearTarjeta('Concorde', 'Supersónico', Colors.grey),
          crearTarjeta('F-22 Raptor', 'Caza de combate', Colors.redAccent),
          crearTarjeta('Cessna 172', 'Entrenamiento ligero', Colors.green),
        ],
      ),
    );
  }

  // Función modificada para usar iconos con colores
  Widget crearTarjeta(String nombre, String subtitulo, Color colorPerfil) {
    return Card(
        elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        // El "leading" es el perfil con forma de dona
        leading: CircleAvatar(
          backgroundColor: colorPerfil,
          child: const Icon(Icons.airplanemode_active, color: Colors.white),
        ),
        title: Text(
          nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitulo),
        // Los tres puntitos que pediste dejar
        trailing: const Icon(Icons.more_vert),
        onTap: () {
          print('Click en $nombre');
        },
      ),
    );
  }
}