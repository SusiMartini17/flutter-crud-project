
import 'package:flutter/material.dart';
import '../model/product.dart';
import '../service/firebase_service.dart';

class AddEditPage extends StatefulWidget {
  final Product? product;

  AddEditPage({this.product});

  @override
  _AddEditPageState createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();

  final service = FirebaseService();

  @override
  void initState() {
    if (widget.product != null) {
      nameController.text = widget.product!.name;
      priceController.text = widget.product!.price;
      imageController.text = widget.product!.imageUrl;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah / Edit")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Nama Produk"),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: "Harga"),
            ),
            TextField(
              controller: imageController,
              decoration: InputDecoration(labelText: "URL Gambar"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                var product = Product(
                  id: widget.product?.id ?? '',
                  name: nameController.text,
                  price: priceController.text,
                  imageUrl: imageController.text,
                );

                if (widget.product == null) {
                  service.addProduct(product);
                } else {
                  service.updateProduct(product);
                }

                Navigator.pop(context);
              },
              child: Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
