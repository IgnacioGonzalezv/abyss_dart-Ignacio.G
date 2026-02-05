import 'dart:math';

import 'package:abyss/abyss.dart' as abyss;
import 'package:abyss/complemet/exploracion.dart';

const hallazgos = [
  '🧬 Peces abisales: ' 'Criaturas',
  '⚠️ Calamar Gigante:' 'Criaturas',
  '💠 Fosas tectónicas: ' 'Geología',
  '🧬 Criaturas bioluminiscentes: ' 'Criaturas',
  '💠 Volcanes submarinos: ' 'Geología',
  '📜 Restos de naufragios: ' 'Arqueología',
  '🧬 Corales profundos: ' 'Biología',
  '💠 Fuentes hidrotermales: ' 'Geología',
]; 

Stream <Exploracion> exploracion() async* {
  final random = Random();
  while (true) {
    await Future.delayed(Duration(seconds: random.nextInt(10) + 1));

    String hallazgo = hallazgos[random.nextInt(hallazgos.length)];
    double profundidad = random.nextDouble() * 11000; // Profundidad en metros
    double presion = 1 + (profundidad / 10); // Presión en atmósferas
    String clasificacion = hallazgo.split(':')[1].trim();
    String objeto = hallazgo.split(':')[0].trim();

  
   
    yield Exploracion(objeto: objeto, profundidad: profundidad, presion: presion, clasificacion: clasificacion);
  }
}

void main(List<String> arguments) async {
  print('✅Iniciando exploración del abismo marino... 🌊');     
  await for (final exploracion in exploracion()) {
    print("${exploracion}\n");
    
    //print("Exploración registrada con éxito. ✅\n");
  }
}
