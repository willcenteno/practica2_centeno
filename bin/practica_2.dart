
import 'dart:io';

void main() {
  int opcion = 0;

  while (opcion != 5) {
    print('\n====================================');
    print('       PRACTICA CALIFICADA N° 2');
    print('       ESTRUCTURAS CONDICIONALES');
    print('====================================');
    print('1. Acceso al Sistema Academico');
    print('2. Rendimiento Academico');
    print('3. Costo de Matricula');
    print('4. Costo de Envio');
    print('5. Salir');
    print('====================================');

    print('Seleccione una opcion:');
    opcion = int.parse(stdin.readLineSync()!);

    switch (opcion) {
      case 1:
        ejercicio1();
        break;
      case 2:
        ejercicio2();
        break;
      case 3:
        ejercicio3();
        break;
      case 4:
        ejercicio4();
        break;
      case 5:
        print('Gracias por utilizar el programa.');
        break;
      default:
        print('Opcion no valida.');
    }
  }
}

// EJERCICIO 1: ACCESO AL SISTEMA ACADEMICO

void ejercicio1() {
  print('\n--- ACCESO AL SISTEMA ACADEMICO ---');

  print('Ingrese su usuario:');
  String usuario = stdin.readLineSync()!;

  print('Ingrese su contraseña:');
  String contrasena = stdin.readLineSync()!;

  print('¿La cuenta esta activa? (si/no):');
  String cuenta = stdin.readLineSync()!;

  if (usuario == 'estudiante' &&
      contrasena == '12345' &&
      cuenta.toLowerCase() == 'si') {
    print('Acceso permitido. Bienvenido al sistema.');
  } else {
    print('Acceso denegado. Verifique sus datos.');
  }
}

// EJERCICIO 2: CLASIFICACION DEL RENDIMIENTO ACADEMICO

void ejercicio2() {
  print('\n--- RENDIMIENTO ACADEMICO ---');

  print('Ingrese el nombre del estudiante:');
  String nombre = stdin.readLineSync()!;

  print('Ingrese la nota final (0 a 20):');
  double nota = double.parse(stdin.readLineSync()!);

  print('Ingrese el porcentaje de asistencia (0 a 100):');
  double asistencia = double.parse(stdin.readLineSync()!);

  print('\nEstudiante: $nombre');

  if (nota >= 18 && asistencia >= 90) {
    print('Rendimiento excelente.');
  } else if (nota >= 14 && asistencia >= 80) {
    print('Rendimiento satisfactorio.');
  } else if (nota >= 11 && asistencia >= 70) {
    print('Rendimiento basico.');
  } else {
    print('Debe mejorar su rendimiento academico.');
  }
}

// EJERCICIO 3: COSTO DE MATRICULA

void ejercicio3() {
  print('\n--- COSTO DE MATRICULA ---');

  print('===== PROGRAMAS DE ESTUDIO =====');
  print('1. Desarrollo de Sistemas de Informacion');
  print('2. Enfermeria Tecnica');
  print('3. Contabilidad');
  print('4. Administracion de Empresas');

  print('Seleccione su programa:');
  int opcion = int.parse(stdin.readLineSync()!);

  String programa = '';
  double precio = 0;

  switch (opcion) {
    case 1:
      programa = 'Desarrollo de Sistemas de Informacion';
      precio = 180;
      break;
    case 2:
      programa = 'Enfermeria Tecnica';
      precio = 150;
      break;
    case 3:
      programa = 'Contabilidad';
      precio = 160;
      break;
    case 4:
      programa = 'Administracion de Empresas';
      precio = 140;
      break;
    default:
      print('Opcion no valida.');
      return;
  }

  print('¿Tiene descuento? (si/no):');
  String respuesta = stdin.readLineSync()!;

  double descuento = 0;

  if (respuesta.toLowerCase() == 'si') {
    descuento = precio * 0.10;
  }

  double total = precio - descuento;

  print('\n===== DETALLE DE MATRICULA =====');
  print('Programa: $programa');
  print('Precio original: S/ ${precio.toStringAsFixed(2)}');
  print('Descuento aplicado: S/ ${descuento.toStringAsFixed(2)}');
  print('Total a pagar: S/ ${total.toStringAsFixed(2)}');
}

// EJERCICIO 4: COSTO DE ENVIO DE UNA COMPRA

void ejercicio4() {
  print('\n--- COSTO DE ENVIO ---');

  print('Ingrese el monto total de la compra:');
  double compra = double.parse(stdin.readLineSync()!);

  print('\n===== ZONA DE ENTREGA =====');
  print('1. Zona urbana');
  print('2. Zona periferica');
  print('3. Zona rural');

  print('Seleccione la zona de entrega:');
  int zona = int.parse(stdin.readLineSync()!);

  double envio = 0;
  String nombreZona = '';

  if (zona == 1) {
    nombreZona = 'Zona urbana';
    envio = 8;
  } else if (zona == 2) {
    nombreZona = 'Zona periferica';
    envio = 15;
  } else if (zona == 3) {
    nombreZona = 'Zona rural';
    envio = 25;
  } else {
    print('Zona de entrega no valida.');
    return;
  }

  if (compra >= 200) {
    envio = 0;
    print('¡Envio gratuito por compra de S/ 200 o mas!');
  }

  double total = compra + envio;

  print('\n===== DETALLE DE COMPRA =====');
  print('Zona: $nombreZona');
  print('Monto de compra: S/ ${compra.toStringAsFixed(2)}');
  print('Costo de envio: S/ ${envio.toStringAsFixed(2)}');
  print('Total a pagar: S/ ${total.toStringAsFixed(2)}');
}
