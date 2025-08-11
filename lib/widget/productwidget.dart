import 'package:api_integration_app/model/jsonmodel.dart';
import 'package:flutter/material.dart';

class Gridwidget extends StatelessWidget {
  final Product product;
  const Gridwidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(child: Image.network(product.thumbnail, fit: BoxFit.cover)),
          Column(children: [Text(product.title), Text('${product.price}')]),
        ],
      ),
    );
  }
}
