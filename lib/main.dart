import 'package:flutter/material.dart';
import 'package:untitled30/homepage.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:untitled30/core/store.dart';
import 'package:untitled30/products.dart';
import 'package:untitled30/cart.dart';

void main() {

  MyStore store = MyStore();
  store.catalog = ProductModel();
  store.cart = CartModel();

  runApp(
    VxState(
      store: store,
      child: const Myapp(),
    ),
  );
}
class Myapp extends StatefulWidget {
  const Myapp({super.key});

  static _MyappState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyappState>();

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  ThemeMode _themeMode = ThemeMode.light;

  void changeTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 22,
          ),
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
          centerTitle: true,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xff121212),
        cardColor: const Color(0xff1e1e1e),
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
          ),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      home: const Homepage(),
    );
  }
}