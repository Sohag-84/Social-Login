import 'package:flutter/material.dart';
import 'package:social_login/service/google_auth_service.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async{
            await GoogleAuthService().signin();
          },
          child: Text("Button"),
        ),
      ),
    );
  }
}
