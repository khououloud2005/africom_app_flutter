import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class FormPage extends StatefulWidget {
  @override
  State<FormPage> createState() => FormPageState();
}

class FormPageState extends State<FormPage> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _niveaueducationController = TextEditingController();
  final _periodestageController = TextEditingController();
  final _choixController = TextEditingController();
  final _domaineController = TextEditingController();
 /* TextEditingController _textController = TextEditingController();*/
  bool afficherChamp = false;
   String? choix;
   String? nomCV;

  void choisirCV() async {
    var resultat = await FilePicker.platform.pickFiles(
      allowedExtensions: ['pdf', 'doc', 'docx'],
      type: FileType.custom,
    );
    
    if (resultat != null) {
      setState(() {
        nomCV = resultat.files.single.name;
      });
    }
  }

  void _Form() {
    String nom = _nomController.text;
    String prenom = _prenomController.text;
    String niveaueducation = _niveaueducationController.text;
    String periodestage = _periodestageController.text;
    String choix = _choixController.text;
    String domaine = _domaineController.text;

    if (nom.isNotEmpty &&
        prenom.isNotEmpty &&
        niveaueducation.isNotEmpty &&
        periodestage.isNotEmpty &&
        choix.isNotEmpty &&
        domaine.isNotEmpty) {
      // Ici vous ajoutez votre logique de connexion
      print(
        'nom: $nom, prenom: $prenom, niveaueducation: $niveaueducation, periodestage: $periodestage , choix: $choix, domaine: $domaine',
      );
      if (choix == "non") {
        print("Utilisateur a choisi non");
        setState(() {
          afficherChamp = true;
        });
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Bienvenue !')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Remplir pour Nous Joindre')),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            TextField(
              controller: _nomController,
              decoration: InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _prenomController,
              decoration: InputDecoration(
                labelText: 'Prenom',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _niveaueducationController,
              decoration: InputDecoration(
                labelText: 'Niveau d\'éducation',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _periodestageController,
              decoration: InputDecoration(
                labelText: 'Periode de Stage',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _choixController,
              decoration: InputDecoration(
                labelText: 'Premier stage ?',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
             TextField(
              controller: _domaineController,
              decoration: InputDecoration(
                labelText: 'Votre Domaine ?',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: choisirCV,
              child: Text('Choisir CV'),
            ),
            if (nomCV != null) Text('CV: $nomCV'),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _Form,
              child: Text('Enregister'),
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
