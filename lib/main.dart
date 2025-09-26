import 'package:flutter/material.dart';
import 'package:khou_app/pages/frontpage.dart' ; 
import'package:khou_app/pages/loginpage.dart' ;
import'package:khou_app/pages/formpage.dart' ;
import 'package:khou_app/pages/comptepage.dart' ;
void main() {
  runApp( khou_App());
}
class khou_App extends StatelessWidget {
  const khou_App({super.key});
@override
 Widget build(BuildContext context) {
 return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes :{
        "/":(context)=>FrontPage(),
        "/login":(context)=>Loginpage(),
        "/compte":(context)=>Comptepage(),
        "/form":(context)=>FormPage(),
      },

 );

 }
}
