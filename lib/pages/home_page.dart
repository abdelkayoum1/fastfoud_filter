import 'package:flutter/material.dart';
import 'package:foud/models/fouditem.dart';
import 'package:foud/widgets/fouditemcategory.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text('food'),
        centerTitle: true,
        elevation: 5,
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      drawer: Drawer(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/classic_burger.jpg',
                  height: 250,
                ),
              ),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FoudItemCategory(foud: foud[index]),
                  );
                },
                itemCount: foud.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
