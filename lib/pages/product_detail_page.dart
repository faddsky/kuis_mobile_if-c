import 'package:flutter/material.dart';
// Import model data produk agar tipe data Product dapat dikenali
import 'package:kuis_if_c/models/product_data.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  // Konstruktor untuk menerima data produk yang dikirim dari halaman sebelumnya
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Menampilkan nama produk pada judul AppBar [cite: 64, 74]
        title: Text(widget.product.name), 
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            // Logika ikon favorit: berwarna merah jika status isFavorite true, 
            // dan putih transparan jika false 
            icon: Icon(
              Icons.favorite,
              color: widget.product.isFavorite ? Colors.red : Colors.white70,
            ),
            onPressed: () {
              // Menggunakan setState untuk memperbarui tampilan saat status favorit diubah
              setState(() {
                // Membalikkan nilai status favorit (toggle) pada objek produk
                widget.product.isFavorite = !widget.product.isFavorite;
              });
            },
          )
        ],
      ),
      // SingleChildScrollView digunakan agar konten dapat discroll jika melebihi ukuran layar
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan gambar produk dari URL internet [cite: 62]
            Image.network(
              widget.product.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              // Menampilkan placeholder ikon jika terjadi error saat memuat gambar
              errorBuilder: (context, error, stackTrace) => 
                  const Center(child: Icon(Icons.broken_image, size: 100)),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Menampilkan Nama Produk dan Rating dalam satu baris (Row) [cite: 64, 67]
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.name,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "⭐ ${widget.product.rating}",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Menampilkan Harga Produk [cite: 66]
                  Text(
                    widget.product.price,
                    style: TextStyle(fontSize: 20, color: Colors.blue[900], fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 30), // Garis pemisah antara harga dan deskripsi
                  // Bagian Judul Deskripsi [cite: 68]
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Menampilkan detail teks deskripsi produk [cite: 68]
                  Text(
                    widget.product.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  // Bagian Judul Kategori [cite: 69]
                  const Text(
                    "Category",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Menampilkan kategori produk menggunakan widget Chip agar lebih menarik [cite: 69]
                  Chip(
                    label: Text(widget.product.category),
                    backgroundColor: Colors.blue[50],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}