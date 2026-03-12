import 'package:flutter/material.dart';
// Import halaman home agar bisa melakukan navigasi setelah login berhasil
import 'home_page.dart'; 

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil dan mengontrol teks dari input username dan password
  final _userController = TextEditingController();
  final _passController = TextEditingController();

  // Fungsi untuk menangani logika pengecekan login
  void _login() {
    // Validasi apakah input sesuai dengan kredensial: Username 'Dila' dan Password '006'
    if (_userController.text == "Dila" && _passController.text == "006") {
      // Menampilkan notifikasi Snackbar jika login berhasil 
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login berhasil!"),
          backgroundColor: Colors.green,
        ),
      );
      
      // Berpindah ke halaman HomePage dan menghapus halaman login dari stack navigasi 
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      // Menampilkan notifikasi Snackbar jika login gagal (input salah) [cite: 34]
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login gagal!"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Padding untuk memberikan jarak antara konten dengan tepi layar
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Menampilkan logo aplikasi dari folder assets
            Image.asset('assets/logo.png', height: 100), 
            const SizedBox(height: 30),
            
            // Field input untuk memasukkan Username [cite: 49]
            TextField(
              controller: _userController,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            
            // Field input untuk Password dengan sensor teks (obscureText) 
            TextField(
              controller: _passController,
              obscureText: true, // Menyembunyikan karakter password
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            
            // Tombol untuk memicu fungsi _login [cite: 51]
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                ),
                child: const Text("Login", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}