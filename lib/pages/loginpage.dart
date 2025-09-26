import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    String email = _emailController.text;
    String password = _passwordController.text;

    if (email.isNotEmpty && password.isNotEmpty) {
      // Ici vous ajoutez votre logique de connexion
      print('Email: $email, Password: $password');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Connexion réussie !')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Connexion')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/stage2.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
             SizedBox(height: 30), // espace entre l'image et les champs

            // Champ Email
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // Champ Mot de passe
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Mot de passe',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),

            // Bouton de connexion
            ElevatedButton(
              onPressed:() 
              {  _login(); 
               String email = _emailController.text;
               String password = _passwordController.text;
                if (email.isNotEmpty && password.isNotEmpty) {
                   Navigator.pushNamed(context, '/form');
                   }
                   },
              child: Text('Se connecter'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
            ),
            SizedBox(height: 20),
             ElevatedButton(
              onPressed:() 
              {  Navigator.pushNamed(context, '/compte');
                   
                   },
              child: Text('S \' inscrire'),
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
