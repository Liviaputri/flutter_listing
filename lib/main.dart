import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Product Listing'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Listing"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(5),
        children: const <Widget>[
          ProductBox(
              name: "iPhone",
              description: "iPhone is the stylish phone ever",
              price: 1000,
              image: "iphone.png"),
          ProductBox(
              name: "Mouse & Keyboard",
              description: "Useful computer accessories",
              price: 200,
              image: "mousekeyboard.png"),
          ProductBox(
              name: "Laptop",
              description: "Laptop is the most productive tool",
              price: 2000,
              image: "laptop.png"),
          ProductBox(
              name: "Tablet",
              description: "Tablet is useful for meetings",
              price: 1500,
              image: "tablet.png"),
          ProductBox(
              name: "Pendrive",
              description: "Pendrive is a storage device",
              price: 100,
              image: "pendrive.png"),
          ProductBox(
              name: "Floppy",
              description: "Old storage medium",
              price: 20,
              image: "floppy.png"),
        ],
      ),
    );
  }
}

class ProductBox extends StatelessWidget {
  const ProductBox({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });

  final String name;
  final String description;
  final int price;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      height: 120,
      child: Card(
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text(name),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/appimages/$image",
                        height: 120,
                      ),
                      const SizedBox(height: 10),
                      Text(description),
                      const SizedBox(height: 10),
                      Text("Price: $price"),
                    ],
                  ),
                  actions: [
                    TextButton(
                      child: const Text("Close"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    )
                  ],
                );
              },
            );
          },
          child: Row(
            children: <Widget>[
              Image.asset(
                "assets/appimages/$image",
                width: 100,
                height: 100,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(description, maxLines: 2),
                      Text("Price: $price"),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}