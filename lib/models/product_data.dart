class Product {
  final String name;
  final String price;
  final double rating;
  final String image; // Sekarang berisi URL 
  final String description;
  final String category;
  bool isFavorite;

  Product({
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
    required this.category,
    this.isFavorite = false,
  });
}

// Data List Produk dengan Link Gambar (Network Image) [cite: 36, 37]
List<Product> listProduct = [
  Product(
    name: "Wireless Mouse",
    price: "IDR 150000",
    rating: 4.5,
    image: "https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?q=80&w=1000", // 
    description: "Wireless mouse ergonomis dengan koneksi 2.4GHz yang stabil dan baterai tahan lama. Cocok untuk penggunaan kantor maupun gaming ringan.",
    category: "Electronics",
  ),
  Product(
    name: "Mechanical Keyboard",
    price: "IDR 450000",
    rating: 4.7,
    image: "https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?q=80&w=1000", // 
    description: "Keyboard mekanik dengan switch biru yang memberikan feedback taktil yang memuaskan dan durabilitas tinggi.",
    category: "Electronics",
  ),
  Product(
    name: "Gaming Headset",
    price: "IDR 350000",
    rating: 4.8,
    image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000", // 
    description: "Headset dengan kualitas suara surround 7.1 untuk pengalaman gaming yang lebih imersif.",
    category: "Audio",
  ),
  Product(
    name: "Monitor 24 Inch",
    price: "IDR 1250000",
    rating: 4.6,
    image: "https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=1000", // 
    description: "Monitor Full HD dengan refresh rate 75Hz, cocok untuk produktivitas maupun hiburan.",
    category: "Display",
  ),
];