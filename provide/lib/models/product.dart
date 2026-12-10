class Product {
  final String name;
  final double price;
  final String image;

  const Product({required this.name, required this.price, required this.image});
}

// The menu. The Home Screen shows this list.
const List<Product> sampleProducts = [
  Product(name: "Jollof Rice", price: 35, image: "assets/images/jollof.jpg"),
  Product(name: "Waakye", price: 30, image: "assets/images/waakye.jpg"),
  Product(name: "Burger", price: 25, image: "assets/images/burger.jpg"),
  Product(name: "Pizza", price: 40, image: "assets/images/pizza.jpg"),
  Product(name: "Sandwich", price: 20, image: "assets/images/sandwich.jpg"),
  Product(name: "Fries", price: 15, image: "assets/images/fries.jpg"),
  Product(name: "Kelewele", price: 12, image: "assets/images/kelewele.jpg"),
  Product(name: "Chicken Wings", price: 28, image: "assets/images/wings.jpg"),
];
