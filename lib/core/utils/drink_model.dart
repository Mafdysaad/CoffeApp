class DrinkModel {
  final String paragraph;
  final String price;
  final String name;
  final String image;

  const DrinkModel({
    required this.image,
    required this.price,
    required this.paragraph,
    required this.name,
  });

  static List<DrinkModel> data = [
    DrinkModel(
      image: "assets/drinks/Banana.png",
      name: "Banana",
      paragraph: "20 Cups of different flavours",
      price: "23",
    ),

    DrinkModel(
      image: "assets/drinks/Salted Caramel.png",
      name: "Milkshake",
      paragraph: "20 Cups of different flavours",
      price: "20",
    ),

    DrinkModel(
      image: "assets/drinks/Chocolate.png",
      name: "Chocolate Drinks",
      paragraph: "20 Cups of different flavours",
      price: "10",
    ),

    DrinkModel(
      image: "assets/drinks/Strawberry.png",
      name: "Strawberry",
      paragraph: "3 Cups of different flavours",
      price: "40",
    ),

    DrinkModel(
      image: "assets/drinks/Banana.png",
      name: "Banana",
      paragraph: "20 Cups of different flavours",
      price: "23",
    ),

    DrinkModel(
      image: "assets/drinks/Salted Caramel.png",
      name: "Milkshake",
      paragraph: "20 Cups of different flavours",
      price: "20",
    ),

    DrinkModel(
      image: "assets/drinks/Chocolate.png",
      name: "Chocolate Drinks",
      paragraph: "20 Cups of different flavours",
      price: "10",
    ),

    DrinkModel(
      image: "assets/drinks/Strawberry.png",
      name: "Strawberry",
      paragraph: "3 Cups of different flavours",
      price: "40",
    ),

    DrinkModel(
      image: "assets/drinks/Salted Caramel.png",
      name: "Milkshake",
      paragraph: "20 Cups of different flavours",
      price: "20",
    ),
  ];
}
