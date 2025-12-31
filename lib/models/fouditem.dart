// ignore_for_file: public_member_api_docs, sort_constructors_first
class Fouditem {
  String image, title;
  double price;
  bool isfavorate;
  Fouditem({
    required this.image,
    required this.title,
    required this.price,
    this.isfavorate = false,
  });

  Fouditem copyWith({bool? isfavorate, String? image, title, double? price}) {
    return Fouditem(
      image: image ?? this.image,
      title: title ?? this.title,
      price: price ?? this.price,
      isfavorate: isfavorate ?? this.isfavorate,
    );
  }
}

List<Fouditem> foud = [
  Fouditem(
    image: 'assets/images/Chicken-Burger-PNG-Photo.png',
    title: 'Beef Burger',
    price: 8.5,
  ),

  // 2 — Chicken Burger (رابط جديد شغال)
  Fouditem(
    image: 'assets/images/Chicken-Supreme-Pizza-.png',
    title: 'Chicken Burger',
    price: 8.5,
  ),

  // 3 — Cheese Burger (رابط جديد شغال)
  Fouditem(
    image:
        'assets/images/download-hamburger-burger-png-image-png-image-pngimg-15.png',
    title: 'Cheese Burger',
    price: 8.5,
  ),

  // 4 — Meat Pizza (رابط جديد شغال)
  Fouditem(
    image: 'assets/images/Pasta-PNG-Image (1).png',
    title: 'Meat Pizza',
    price: 8.5,
  ),

  Fouditem(
    image: 'assets/images/chicken_burger.png',
    title: 'Pasta',
    price: 8.5,
  ),
];
