//A Future<T> is a promise that a value of type T will be available at some point.
//It's either pending, completed with a value, or completed with an error.

Future<String> fetchUsername() {
  // Simulate a network delay
  return Future.delayed(Duration(seconds: 2), () => 'menna');
}

void main() async {
  try {
    print('Fetching...');
   String result = await fetchUsername();
   print(result);
  } catch (e) {}
}
