// assume products in an online store
String dress1color = 'red';
String dress1category = 'women';
int dress1price = 10;

// now add a new property thumb photo ==> you need to loop through the code to find all the products and add the new thumb photo
// can we write a function that prints a product info ???
// not scalable , repeatable , hard to modify
// we need a blueprint

// class Dress {
//   String color;
//   String category;
//   int price;
//   String priceLabel;
//   Dress(this.color, this.category, this.price)
//     : priceLabel = price >= 50 ? 'غالي' : 'رخيص' {
//     //any code here is executed after the fields have been initialized and saved
//   }
//   // : is very important especially if you are using final
//   void printDress() {
//     print('''
//  the color is $color
//  the price is $price
//  the pricelabel is $priceLabel
//      ''');
//   }
// }


// what if i want to add shirts now and they has things in common with dresses
//inheritance to the rescue

abstract class Product {
  String color;
  String category;
  int price;
  String priceLabel;
  Product(this.color, this.category, this.price): priceLabel = price >= 50 ? 'expensive' : 'cheap';
  Product.makeDefault():category='default' , price = 00 , color ='default' , priceLabel ='default';
  void printinfo() {
    print(color);
    print(category);
    print(priceLabel);
  }
}

class Dress extends Product {
  String fit;
  Dress(String color, String category, int price, this.fit): super(color, category, price);

  void printinfo() {
    super.printinfo();
    print(fit);
  }
}

class Shirt extends Product {
  int length;
  Shirt(String color, String category, int price, this.length): super(color, category, price);
  void printinfo() {
    super.printinfo();
    print(length);
  }
}

//what if we want to add some capabilities but we are inly allowed to inherit from one class
mixin Washable {
  void wash() => print('can bae washed at home');
}

mixin Ironable {
  void iron() => print('can be ironed');
}

class Pants with Washable, Ironable {}


void main() {
  Dress dress = Dress('red', 'women', 70, 'oversized');
  Dress anotherDress = Dress('red', 'kids', 20, 'regular');
  Shirt shirt = Shirt('blue', 'men', 10, 50);
  Shirt anotherShirt = Shirt('blue', 'kids', 1000, 80);
  List<dynamic> products = [dress, anotherDress, shirt, anotherShirt];

  //encapsulation ==> hide fields, expose getters and setters
  //to hide fields use _ ==> String _password
  //you can also make methods private
  //dart only provides library level privacy not class level privacy


 // This is Polymorphic Behavior via Upcasting
  for (Product prod in products) {
    prod.printinfo(); 
    // 1. Upcasting allows treating all subclasses (Dress, Shirt) as Product.
    // 2. Polymorphism (Dynamic Dispatch) ensures that at runtime, 
    //    the overridden printinfo() of the ACTUAL object (Dress/Shirt) is executed.
    
    print(prod.category); // OK: 'category' is defined in Product base class.
    
    // print(prod.fit);   // COMPILE ERROR: Static type 'Product' has no field 'fit'.
                          // Upcasting hides subclass-specific members at compile time.
  }

  // Safe Downcasting approach using 'is':
  for (Product prod in products) {
    if (prod is Dress) {
      print(prod.fit); // SAFE: Dart automatically type-promotes 'prod' to Dress here.
    }
  }
  }
