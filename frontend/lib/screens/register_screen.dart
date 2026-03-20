import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _fnController = TextEditingController();
  final TextEditingController _lnController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  Future<void> _register() async {
    final response = await http.post(
      Uri.parse('https://marianne-plectognathic-untyrannically.ngrok-free.dev/api/Auth/register'),
      headers: {"Content-Type": "application/json",
      "Accept": "application/json",
      "ngrok-skip-browser-warning": "true",},
      body: jsonEncode({
        "firstName": _fnController.text,
        "lastName": _lnController.text,
        "email": _emailController.text,
        "password": _passController.text,
      }),
    );

    if (response.statusCode == 200) {
      Navigator.pop(context);
    } else {
      print("Greška pri registraciji");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registracija")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _fnController, decoration: InputDecoration(labelText: "Ime")),
            TextField(controller: _lnController, decoration: InputDecoration(labelText: "Prezime")),
            TextField(controller: _emailController, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: _passController, decoration: InputDecoration(labelText: "Lozinka"), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: Text("Registriraj se"))
          ],
        ),
      ),
    );
  }
}