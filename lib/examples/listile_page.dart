import 'package:flutter/material.dart';

//listile es una widget que representa una fila prediseñada con iconos, imágenes, tíutlos, subtitulos, interacciones, etc.

class ListilePage extends StatelessWidget {
  const ListilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List tile PAGE"), backgroundColor: Colors.grey[400],),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: Colors.grey[300],
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Isaac Jhon"),
                subtitle: Text("Disponible"),
                trailing: Icon(Icons.arrow_forward), //icono al final
                onTap: () => print("tapeado"),
              )
            )
          ],
        ),
      ),
    );
  }
}