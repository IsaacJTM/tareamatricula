import 'package:flutter/material.dart';

class ExpansiontitlePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expansion title"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExpansionTile(
              title: Text("Título"), //Texto o widget principal
              subtitle: Text("Subtitulo"),
              leading: Icon(Icons.person),
              initiallyExpanded: false, //indicador que indica si inicia expandido
              onExpansionChanged: (bool isOpen){
                print("Esta abierto : ${isOpen}");
              },
              collapsedBackgroundColor: Colors.yellow[100], //color cuando esta cerrado
              backgroundColor: Colors.blue[100], //Color cuando esta expandido
              iconColor: Colors.yellow[200], //Color de los íconos
              textColor: Colors.orange[200], //Color de los texto solo del expansive
              children: [
                ListTile(
                  title: Text("Elemento1"),
                ),
                ListTile(
                  title: Text("Elemento2"),
                ),
                ListTile(
                  title: Text("Elemento3"),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}