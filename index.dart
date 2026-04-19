import 'dart:io';

void main() {
  print('Hola. Bienvenido al calcular de años');
  print('Escribe tu nombre');
  String? nameimput = stdin.readLineSync();
  print(
    'Hola $nameimput !\nEscribe tu fecha de nacimiento en formato dd/mm/aa',
  );
  String? birthdayinput = stdin.readLineSync();
  DateTime? dateConverted = _convertToDateTime(birthdayinput!);
  if (dateConverted == null) {
    print('La fecha de nacimiento es invalida, escribiste $birthdayinput');
    return;
  }

  var person = Person(
    nombre: nameimput,
    birthday: dateConverted,
    age: DateTime.now().year - dateConverted.year,
  );

  print('Tu nombre es: ${person.nombre}');
  print('Tu fecha de nacimiento: ${person.birthday}');
  print('Tu edad es de: ${person.age} años!');
}

DateTime? _convertToDateTime(String date) {
  List<String> parts = date.split('/');
  if (parts.length != 3) return null;
  return DateTime.tryParse('${parts[2]}-${parts[1]}- ${parts[0]}');
}

class Person {
  final String? nombre;
  final DateTime? birthday;
  final int? age;
  Person({this.nombre, this.birthday, this.age});
}
