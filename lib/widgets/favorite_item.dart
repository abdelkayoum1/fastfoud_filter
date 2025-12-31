import 'package:flutter/material.dart';
import 'package:foud/models/fouditem.dart';

class FavoriteItemm extends StatefulWidget {
  const FavoriteItemm({super.key});

  @override
  State<FavoriteItemm> createState() => _FavoriteItemState();
}

class _FavoriteItemState extends State<FavoriteItemm> {
  List<Fouditem> favoratefilter = [];

  /*
  void setState(VoidCallback fn) {
    isfavorate();
    filter();
    super.setState(fn);
  }
  */

  void filter() {
    favoratefilter = foud
        .where((fouditem) => fouditem.isfavorate == true)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    filter();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text('favorite ', style: TextStyle(color: Colors.white)),
      ),
      body: favoratefilter.isEmpty
          ? Center(child: Text('لاتوجد  عناصر مفضلة'))
          : ListView.builder(
              itemCount: favoratefilter.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: ListTile(
                      leading: Image.asset(favoratefilter[index].image),
                      title: Text(favoratefilter[index].title),
                      subtitle: Text(favoratefilter[index].price.toString()),
                      trailing: Icon(Icons.favorite, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
