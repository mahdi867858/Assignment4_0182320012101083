import 'dart:io';

void main() async {
  var file = File('hello.txt');
  await file.writeAsString('\nFriend: Dhiraj', mode: FileMode.append);
  print('Friend name appended to hello.txt');
}
