class Exploracion {

final DateTime horaHallazgo;
final double profundidad;
final double presion;
final String clasificacion;
final String objeto;


Exploracion({
  required this.profundidad,
  required this.presion,
  required this.objeto,
  required this.clasificacion,
}): horaHallazgo = DateTime.now();

@override
String toString() {
return '📡 SONAR: Enviando pulso...[¡¡¡PING!!!]...\n"=================Imprimiendo Registro================="\n|⌚ Hora del Hallazgo: [$horaHallazgo]|\n| Profundidad: ⚓ ${profundidad.toStringAsFixed(2)}m |  \n|Presion: 🌡️ ${presion.toStringAsFixed(2)} atm |  \n|Clasificacion: $clasificacion | \n|Hallazgo: $objeto| \n';
}

}