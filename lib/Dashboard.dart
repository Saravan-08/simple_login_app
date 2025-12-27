import 'package:flutter/material.dart';
import 'signInPage.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
void signOut(){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInPage()));
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ) ,
      body: Column(
        mainAxisAlignment:  MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center ,
        children: [Text(
          "Congragulations! We integrated successfully..",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: () => signOut(), child:Text('Sign Out'))
          ]
        ),
    );
  }
}