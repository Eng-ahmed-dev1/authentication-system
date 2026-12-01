import 'package:authentication_system/Models/product.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  final Product product;

  const DetailsPage({super.key, required this.product});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.vertical(
            bottom: Radius.circular(12),
          ),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: Text(
          "Details Page",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Container(
          width: 600,
          height: 750,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            color: Colors.blueGrey,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              Container(
                width: 450,
                height: 500,
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(blurRadius: 50, spreadRadius: 10)],
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    widget.product.imageUrl,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.category_outlined,
                        size: 20,
                        color: Colors.teal,
                      ),
                      Text(
                        widget.product.category,
                        style: TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    widget.product.name,
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                widget.product.description,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight(500)),
              ),
              SizedBox(height: 10),

              Text(
                "${widget.product.pirce} \$",
                style: const TextStyle(
                  color: Colors.indigo,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
