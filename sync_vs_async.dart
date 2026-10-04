import 'dart:io';
import 'dart:isolate';


//Dart is single-threaded. It runs one event at a time. When something takes a long time (e.g., reading a file, making a network request), a synchronous program would freeze — it blocks the thread. 
//Sync = do this now, wait for it, then continue. 
//Async = start this, continue doing other things, come back when it's done.


void main() async{

  // // SYNCHRONOUS (blocking) — program waits here
  // print('File');
  // String content = File('data.txt').readAsStringSync();
  // print('This prints AFTER the file is read');
 

//  // ASYNCHRONOUS (non-blocking) — program continues
//   File('data.txt').readAsString().then((content) {
//     print('File is read');
//   });
//    print('This prints BEFORE the file is done reading');



//  await File('data.txt').readAsString();
//  print('File is read');
//  print('This prints After the file is done reading');

}

// void heavyWork(SendPort sendPort) {
//   int sum = 0;
//   for (int i = 0; i < 1000000000; i++) sum += i;
//   sendPort.send(sum); 
// }
 
// void main() async {
//   final receivePort = ReceivePort();

//   await Isolate.spawn(heavyWork, receivePort.sendPort);
//   final result = await receivePort.first;
//   print('result $result');
//   receivePort.close();
// }



// main thread                    isolate
//      |                            |
//      |--- sendPort -------------->|
//      |                            | working
//      |                            | working
//      |<-- sendPort.send(sum) -----|
//      |
//  result recieved