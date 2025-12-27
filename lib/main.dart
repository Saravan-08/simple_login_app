import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Dashboard.dart';
import 'signInPage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(MyApp(
    tokens: prefs.getString('token'),
  ));
}

class MyApp extends StatelessWidget {
  final tokens;
  const MyApp({Key? key, this.tokens}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity),
      home: (tokens!= null && JwtDecoder.isExpired(tokens)==false)
          ? Dashboard()
          : SignInPage(),

    );
  }
}


