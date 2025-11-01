import 'dart:io';

void main() async {
  var file = File('hello.txt');
  await file.writeAsString('My name is Mahdi');
  print('Name written to hello.txt');
}
