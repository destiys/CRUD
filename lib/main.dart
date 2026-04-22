import 'package:flutter/material.dart';

// Membuat model
class Product {
  String name;
  int price;
  String imageUrl; // Tambahkan field baru

  Product({required this.name, required this.price, required this.imageUrl});
}

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProductPage(),
  ));
}

class ProductPage extends StatefulWidget {
  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List<Product> products = [];

  void addProduct(Product product) {
    setState(() {
      products.add(product);
    });
  }

  void updateProduct(int index, Product product) {
    setState(() {
      products[index] = product;
    });
  }

  void deleteProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
  }

  void showForm({Product? product, int? index}) {
    TextEditingController nameController =
        TextEditingController(text: product?.name ?? "");
    TextEditingController priceController =
        TextEditingController(text: product?.price.toString() ?? "");
    // Controller baru untuk URL Gambar
    TextEditingController imageController =
        TextEditingController(text: product?.imageUrl ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(product == null ? "Tambah Produk" : "Edit Produk"),
        content: SingleChildScrollView( // Agar tidak error overflow saat keyboard muncul
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Nama")),
              TextField(
                controller: priceController,
                decoration: InputDecoration(labelText: "Harga"),
                keyboardType: TextInputType.number,
              ),
              // Input Field Baru untuk Link Gambar
              TextField(
                controller: imageController,
                decoration: InputDecoration(labelText: "Link URL Gambar"),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  priceController.text.isNotEmpty) {
                final newProduct = Product(
                  name: nameController.text,
                  price: int.parse(priceController.text),
                  imageUrl: imageController.text, // Simpan URL Gambar
                );

                if (product == null) {
                  addProduct(newProduct);
                } else {
                  updateProduct(index!, newProduct);
                }

                Navigator.pop(context);
              }
            },
            child: Text("Simpan"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("CRUD Produk"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white),
      body: products.isEmpty
          ? Center(child: Text("Belum ada produk."))
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, index) {
                return ListTile(
                  // Menampilkan Gambar di bagian depan (Leading)
                  leading: Container(
                    width: 50,
                    height: 50,
                    child: products[index].imageUrl.isNotEmpty
                        ? Image.network(
                            products[index].imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.broken_image), // Jika link error
                          )
                        : Icon(Icons.image), // Jika link kosong
                  ),
                  title: Text(products[index].name),
                  subtitle: Text("Rp ${products[index].price}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.orange),
                        onPressed: () =>
                            showForm(product: products[index], index: index),
                      ),
                      IconButton(
                        onPressed: () {
                          deleteProduct(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      )
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}