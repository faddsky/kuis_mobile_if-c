import 'package:flutter/material.dart';
// Import model data produk agar dapat menampilkan daftar produk yang ada
import 'package:kuis_if_c/models/product_data.dart';
// Import halaman detail agar bisa melakukan navigasi ke rincian produk
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products List Page"), // Judul halaman di AppBar [cite: 52]
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), // Tombol untuk keluar dari aplikasi [cite: 38]
            onPressed: () {
              // Navigasi kembali ke halaman Login dan menghapus riwayat halaman sebelumnya
              Navigator.pushReplacementNamed(context, '/');
            },
          )
        ],
      ),
      // Menampilkan daftar produk menggunakan ListView.builder agar efisien 
      body: ListView.builder(
        itemCount: listProduct.length, // Menentukan jumlah baris sesuai jumlah data produk
        padding: const EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final product = listProduct[index];
          // Menggunakan Card untuk memberikan tampilan panel pada setiap produk
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Menampilkan gambar produk dari internet menggunakan URL
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    product.image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    // Menampilkan ikon rusak jika gambar gagal dimuat
                    errorBuilder: (context, error, stackTrace) => 
                        const Center(child: Icon(Icons.broken_image, size: 50)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Menampilkan Nama Produk [cite: 37, 53]
                          Text(
                            product.name,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          // Menampilkan Rating Produk [cite: 37, 54]
                          Text("Rating: ${product.rating}"),
                          const SizedBox(height: 4),
                          // Menampilkan Harga Produk [cite: 37, 55]
                          Text(
                            product.price,
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      // Tombol "More" untuk navigasi ke halaman detail produk [cite: 37, 56]
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(product: product),
                            ),
                          ).then((value) {
                            // Me-refresh tampilan halaman agar status favorit terbaru terupdate
                            (context as Element).markNeedsBuild();
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[800],
                        ),
                        child: const Text("More", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}