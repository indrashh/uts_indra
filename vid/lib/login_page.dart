import 'package:flutter/material.dart';

// 1. Ubah menjadi StatefulWidget
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 2. Buat GlobalKey untuk Form
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          // 3. Bungkus Column dengan Form
          child: Form(
            key: _formKey, // 4. Hubungkan key
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),
                const Icon(
                  Icons.play_circle_fill,
                  size: 80,
                  color: Colors.deepPurpleAccent,
                ),
                const SizedBox(height: 20),
                Text(
                  "Selamat Datang di VidPro",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  "Edit video profesional, langsung dari genggaman.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 40),

                // 5. Ubah TextField menjadi TextFormField
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Email atau Username",
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  // 6. Tambahkan validator
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // 7. Ubah TextField menjadi TextFormField
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                  obscureText: true,
                  // 8. Tambahkan validator
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // 9. Update tombol
                ElevatedButton(
                  child: const Text("LOGIN"),
                  onPressed: () {
                    // 10. Jalankan validasi
                    if (_formKey.currentState!.validate()) {
                      // Jika form valid, baru navigasi
                      Navigator.pushReplacementNamed(context, '/dashboard');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
