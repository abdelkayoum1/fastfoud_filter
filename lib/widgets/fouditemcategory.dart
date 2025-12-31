import 'package:flutter/material.dart';
import 'package:foud/models/fouditem.dart';

class FoudItemCategory extends StatefulWidget {
  const FoudItemCategory({super.key, required this.foud});

  final Fouditem foud;

  @override
  State<FoudItemCategory> createState() => _FoudItemCategoryState();
}

class _FoudItemCategoryState extends State<FoudItemCategory> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(widget.foud.image, height: 50),
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    width: 30,
                    height: 30,

                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          widget.foud.isfavorate = !widget.foud.isfavorate;
                        });
                      },
                      child: Icon(
                        Icons.favorite,
                        color: widget.foud.isfavorate
                            ? Colors.orange
                            : Colors.red,
                      ),
                      // Icon(Icons.favorite, color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),

            Text(
              widget.foud.title,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('\$${widget.foud.price}', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
