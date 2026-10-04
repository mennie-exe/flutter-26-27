import 'dart:io';
 
void main() async {

  final file = File('data.txt');
  try {
   String content = await file.readAsString(); //return Future<String>
   print(content);
  } on FileSystemException catch (e) {
    print('file not found at: ${e.path}');
  }
 
  await for (var chunk in file.openRead()) {
    print('chunk length${chunk.length}');
  }
}
