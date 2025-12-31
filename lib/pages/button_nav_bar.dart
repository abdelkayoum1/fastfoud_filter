import 'package:flutter/material.dart';
import 'package:foud/pages/home_page.dart';
import 'package:foud/widgets/favorite_item.dart';

class ButtonNavBar extends StatefulWidget {
  const ButtonNavBar({super.key});

  @override
  State<ButtonNavBar> createState() => _ButtonNavBarState();
}

class _ButtonNavBarState extends State<ButtonNavBar> {
  int index = 0;
  List<Widget> list = [
    HomePage(),
    Center(child: FavoriteItemm()),
    Center(child: Text('jndjvjn')),
  ];
  void change(int newindex) {
    setState(() {
      index = newindex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.amber,

        currentIndex: index,
        onTap: (index) {
          setState(() {
            change(index);
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
        ],
      ),
      body: list[index],
    );
  }
}
