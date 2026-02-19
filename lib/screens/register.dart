import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_service.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();

  bool loading = false;
  String msg = "";

  void register() async {
    if (emailCtrl.text.isEmpty || passwordCtrl.text.isEmpty || 
        firstNameCtrl.text.isEmpty || lastNameCtrl.text.isEmpty ||
        usernameCtrl.text.isEmpty) {
      setState(() => msg = "Please fill all required fields");
      return;
    }

    if (passwordCtrl.text.length < 6) {
      setState(() => msg = "Password must be at least 6 characters");
      return;
    }

    setState(() {
      loading = true;
      msg = "";
    });

    try {
      bool success = await AuthService.register(
        email: emailCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
        firstName: firstNameCtrl.text.trim(),
        lastName: lastNameCtrl.text.trim(),
        username: usernameCtrl.text.trim(),
      );

      if (!mounted) return;
      setState(() => loading = false);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account created successfully!"), backgroundColor: Colors.green),
        );
        Navigator.pop(context);
      } else {
        setState(() => msg = "Registration failed. Please check your settings.");
      }
    } on AuthException catch (e) {
      setState(() { loading = false; msg = e.message; });
    } catch (e) {
      setState(() { loading = false; msg = "An unexpected error occurred."; });
    }
  }

  // Custom function for cleaner code
  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon, {bool isPassword = false, TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: ctrl,
        obscureText: isPassword,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue.shade700),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text("System Registration"),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.person_add_alt_1, size: 60, color: Colors.blueGrey),
            const SizedBox(height: 10),
            const Text("Create your account to receive early warnings", textAlign: TextAlign.center, style: TextStyle(color: Colors.blueGrey)),
            const SizedBox(height: 20),
            
            _buildTextField(usernameCtrl, "Username", Icons.alternate_email),
            _buildTextField(firstNameCtrl, "First Name", Icons.person),
            _buildTextField(lastNameCtrl, "Last Name", Icons.person_outline),
            _buildTextField(emailCtrl, "Email Address", Icons.email, type: TextInputType.emailAddress),
            _buildTextField(passwordCtrl, "Password (Min. 6 chars)", Icons.lock, isPassword: true),

            if (msg.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Text(msg, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
              ),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700, // Warning/Alert color motif
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: loading ? null : register,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("REGISTER ACCOUNT", style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}