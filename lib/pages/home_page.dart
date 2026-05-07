import 'package:appmatricula/models/carrera_model.dart';
import 'package:appmatricula/models/matricula_model.dart';
import 'package:appmatricula/models/persona_model.dart';
import 'package:appmatricula/models/universidad_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<PersonaModel> personas = [];

  List<Widget> listarElementos(List<MatriculaModel> matriculas){
    return matriculas.map((matricula) => 
      Card(
        color: Colors.grey[300],
        child: ListTile(
        leading: Icon(Icons.person),
        title: Text(matricula.carrera.nombre),
        subtitle: Text(matricula.estudiante.nombre),
        trailing: Icon(Icons.restore_from_trash), //icono al final
      ))
    ).toList();
  }

  UniversidadModel tecsup = 
  UniversidadModel(
    nombre: "TECSUP", 
    ruc: "20165494916", 
    direccion: "Av. Lima 135", 
    telefono: "978486131", 
    matricula: []
  );

  CarreraModel desarrollador = 
  CarreraModel(
    nombre: "Developer", 
    duracion: "3 años"
  );

  PersonaModel estudiante1  =  
  PersonaModel(
    nombre: "Isaac Jhon", 
    apellido: "Torres", 
    direccion: "Av. 124 Perú",
    dni: "73159918", 
    nacionalidad: "Peruano"
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: (){
                tecsup.matricula.add(
                  MatriculaModel(
                    fecha: "30/04/2026", 
                    hora: "20:19", 
                    estudiante: estudiante1, 
                    carrera: desarrollador
                  )
                );
                setState(() {});
              },
              child: Text("Agregar Persona")
            ),
            Text(tecsup.nombre),
            ...listarElementos(tecsup.matricula)
          ],
        ),
      ),
    );
  }
}