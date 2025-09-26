
import 'package:flutter/material.dart';

class Comptepage extends StatefulWidget {
  @override
  State<Comptepage> createState() => _ComptepageState();
}

class _ComptepageState extends State<Comptepage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ppasswordController = TextEditingController();

  void _Compte() {
    String email = _emailController.text;
    String password = _passwordController.text;
    String ppassword = _ppasswordController.text;

    if (email.isNotEmpty && password.isNotEmpty && ppassword.isNotEmpty ) {
      // Ici vous ajoutez votre logique de connexion
      print('Email: $email, Password: $password , ppassword: $ppassword');
      if (password != ppassword) {
         ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('le mote de passe ne correspond pas')),
      );
      } 
      else{
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Enregistrement réussie !')));
    }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inscription')),
      body: Center(
        child: Column(
          children: [
            // Champ Email
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Mote de passe',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _ppasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Confirmer le mote de passe',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _Compte();
                String email = _emailController.text;
                String password = _passwordController.text;
                String ppassword = _passwordController.text;

                if (email.isNotEmpty &&
                    password.isNotEmpty &&
                    ppassword.isNotEmpty && _passwordController.text == _ppasswordController.text) {
                  Navigator.pushNamed(context, '/form');
                }
              },
              child: Text('Enregistrer'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
