import 'package:flutter/material.dart';
import 'package:united_paws/data_base_interface.dart';
import 'package:united_paws/routes_module.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/": (context) => const MainWindow(),
        "/home" :(context) => Home(),
        "/authorization": (context) => AuthorizationWindow(),
        "/registration": (context) => RegistrationWindow(),
        "/profile": (context) => ProfileWindow(currentUserInfo),
        "/map": (context) => MapWindow(currentUserInfo),
        "/posts": (context) => PostsWindow(POSTS),
        "/contacts": (context) => ContactsWindow(currentUserInfo),
        "/newpost":(context) => CreateNewPostWindow(),
      },
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
    );
  }
}
