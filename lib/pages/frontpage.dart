import 'package:flutter/material.dart';

class FrontPage extends StatefulWidget {
  @override
  State<FrontPage> createState() => FrontPageState();
}

class FrontPageState extends State<FrontPage> {
    void initState() {
    super.initState();
    
    // Timer de 5 secondes pour naviguer automatiquement
     Future.delayed(Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vouloir, c’est pouvoir'),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Image de fond
          Container(
              width: double.infinity,
            height: double.infinity, 
            child : Image.asset(
              'assets/images/stage1.png', 
              fit: BoxFit.cover, 
            ),
           
          ),
          
          // Couche semi-transparente pour améliorer la lisibilité
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white.withOpacity(0.3),
          ),
          
          // Contenu par-dessus l'image
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Titre principal
                Text(
                  'Bienvenue',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    
                  ),
                ),
                SizedBox(height: 20),
                
                // Sous-titre
                Text(
                  'Application de stage',
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.black,

                  ),
                ),
                SizedBox(height: 40),
                
                // Bouton de connexion
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text(
                    'Se connecter',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


