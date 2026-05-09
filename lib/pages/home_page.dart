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
  List<UniversidadModel> instituciones = [];
  int? expandedIndex;

  void eliminarMatricula(List<MatriculaModel> matriculas, MatriculaModel matricula){
    showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text("Confirmar Eliminación", 
          style: TextStyle(
            color: Colors.red[400]
            ),
            textAlign: TextAlign.center,
            ),
          content: Text(
            "Estas seguro de eliminar la matrícula de ${matricula.estudiante.nombre} ${matricula.estudiante.apellido} de ${matricula.carrera.nombre.toUpperCase()}"
          ),
          actions: [
            TextButton(onPressed: () {
              Navigator.pop(context);
            }, 
            child: Text("Cancelar"),
            ),
            ElevatedButton(onPressed: () {
              setState(() => matriculas.remove(matricula));
              Navigator.pop(context);
            },
              child: Text("Sí, eliminar")
            )
          ],
        );
      }
    );
    
  }

  void eliminarMatriculas(UniversidadModel universidad_model){
    showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text("Limpiar todas las matrículas"),
          content: Text(
            "Estas seguro de eliminar TODAS las matriculas de ${universidad_model.nombre}"
          ),
          actions: [
            TextButton(onPressed: () {
              Navigator.pop(context);
            }, 
            child: Text("Cancelar"),
            ),
            ElevatedButton(onPressed: () {
              setState(() => universidad_model.matricula.clear());
              Navigator.pop(context);
            },
              child: Text("Sí, eliminar")
            )
          ],
        );
      }
    );
  }

  void editarMatricula(MatriculaModel matricula){
     showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text("Editar Carrera"),
          content: Text(
            "Estas seguro editar la carrera ${matricula.carrera.nombre} y el nombre estudiante ${matricula.estudiante.nombre}"
          ),
          actions: [
            TextButton(onPressed: () {
              Navigator.pop(context);
            }, 
            child: Text("Cancelar"),
            ),
            ElevatedButton(onPressed: () {
              setState(() {
                matricula.estudiante.nombre = "Jhon";
                matricula.carrera.nombre = "Ingeniería Civil";
              });
              Navigator.pop(context);
            },
              child: Text("Sí, editar")
            )
          ],
        );
      }
    );
  }

  List<Widget> listarElementos(List<MatriculaModel> matriculas){
    return matriculas.map((matricula) => 
      ListTile(
        leading: Icon(Icons.person),
        title: Text("${matricula.carrera.nombre} -  ${matricula.carrera.duracion}"),
        subtitle: Text("${matricula.estudiante.nombre} ${matricula.estudiante.apellido}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => eliminarMatricula(matriculas, matricula),
              icon: Icon(
                Icons.delete, 
              ),  
            ),
            IconButton(
              onPressed: () => editarMatricula(matricula), 
              icon: Icon(
                Icons.edit
              )
            )
          ],
        ),       //icono al final
      )).toList();
  }

  Widget _buildCabeceraInstitucion(UniversidadModel institucion){
    return  Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(institucion.nombre, 
                  style: TextStyle(
                    fontSize: 16
                  ),
                ),
                IconButton(onPressed: (){
                    institucion.matricula.add(
                      MatriculaModel(
                        fecha: "30/04/2026", 
                        hora: "20:19", 
                        estudiante:   PersonaModel(
                          nombre: "Isaac Jhon", 
                          apellido: "Torres", 
                          direccion: "Av. 124 Perú",
                          dni: "73159918", 
                          nacionalidad: "Peruano"
                        ), 
                        carrera:   CarreraModel(
                          nombre: "Developer", 
                          duracion: "3 años"
                        )
                      )
                    );
                    setState(() {});
                  },
                  icon: Icon(Icons.add_circle_outline)
                ),
                IconButton(onPressed: () => eliminarMatriculas(institucion), 
                  icon: Icon(
                    Icons.cleaning_services_outlined
                    )
                ),
              ],
            );
  }

  void _modalUniversidades(){
    TextEditingController textNombre = TextEditingController();
    TextEditingController textRuc = TextEditingController();
    TextEditingController textDireccion = TextEditingController();
    TextEditingController textTelefono = TextEditingController();
    showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
            title: Text("Ingresar Insitucion"),
            content:  SizedBox(
              width: 450,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                      TextField(
                        maxLength: 30,
                        controller: textNombre,
                        decoration: InputDecoration(
                          labelText: "Nombre Institucion"
                        ),
                      ),
                      SizedBox(height: 21),
                      TextField(
                        maxLength: 10,
                        controller: textRuc,
                        decoration: InputDecoration(
                          labelText: "Ruc Institucion"
                        ),
                      ),
                      SizedBox(height: 21),
                      TextField(
                        maxLength: 50,
                        controller: textDireccion,
                        decoration: InputDecoration(
                          labelText: "Direccion Institucion"
                        ),
                      ),
                      SizedBox(height: 21),
                      TextField(
                        maxLength: 11,
                        controller: textTelefono,
                        decoration: InputDecoration(
                          labelText: "Teléfono Institucion"
                        ),
                      ),
                    ],
                  ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context), 
                child: Text("Cancelar")
              ),
              ElevatedButton(onPressed: () { 
                setState(() {
                    instituciones.add(UniversidadModel(
                    nombre: textNombre.text.toUpperCase(), 
                    ruc: textRuc.text, 
                    direccion: textDireccion.text, 
                    telefono: textTelefono.text, 
                    matricula: [])
                    );
                  });
                  Navigator.pop(context); 
                },
                child: Text(
                  "Crear"
                )
              )
            ],
        );
      }
    );
  }

  Widget _builExpansionInstitute(int index,UniversidadModel universidad_model){
   return ExpansionTile(
      key: ValueKey('expansionTile_$index${expandedIndex == index}'),
      initiallyExpanded: expandedIndex == index,
      shape:  Border(), 
      collapsedShape:  Border(),
      title: _buildCabeceraInstitucion(universidad_model),
      children: [
           ...listarElementos(universidad_model.matricula),
      ],
      onExpansionChanged: (bool isOpen){
        expandedIndex = isOpen ? index : null;
        setState(() {});
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Matricula App"),
        backgroundColor: Colors.grey[400],
        actions: [
          IconButton(
            onPressed: () => _modalUniversidades(),
            icon: Icon(Icons.add_business_sharp)
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            for(int i = 0; i<instituciones.length; i++)
              Column(
                children: [
                  Card(
                    color: Colors.grey[200],
                    child: _builExpansionInstitute(i, instituciones[i])
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }
}