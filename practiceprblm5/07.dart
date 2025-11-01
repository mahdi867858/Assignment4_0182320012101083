import 'dart:io';

void main() async {
  var file = File('students.csv');


  await file.writeAsString('Name,Age,Address\n');
  await file.writeAsString('Mahdi,22,Sylhet\n', mode: FileMode.append);
  await file.writeAsString('Dhiraj,23,Chittagong\n', mode: FileMode.append);


  var content = await file.readAsString();
  print('--- Student Data ---');
  print(content);
}
