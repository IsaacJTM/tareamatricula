import 'package:appmatricula/models/matricula_model.dart';

class UniversidadModel {
  String nombre;
  String ruc;
  String direccion;
  String telefono;
  List<MatriculaModel> matricula;

  UniversidadModel({
    required this.nombre,
    required this.ruc,
    required this.direccion,
    required this.telefono,
    required this.matricula
  });
}