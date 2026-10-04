abstract class Animal {
  String name;
  Animal(this.name);

  void describe() => print(name); 
  void makeSound();               
}


class Dog extends Animal {
  Dog(String name) : super(name);

  @override
  void makeSound() => print('Woof!');
  
}

class Dog2 implements Animal {
  @override
  String name;
  Dog2(this.name);

  @override
  void describe() => print(name); 
  @override
  void makeSound() => print('Woof!');
}