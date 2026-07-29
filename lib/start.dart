import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled30/products.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:untitled30/catalog_item.dart';
import 'package:untitled30/cart_page.dart';
import 'package:untitled30/settings_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  Future<void> loadProducts() async {
    final String jsonString =
    await rootBundle.loadString('assets/products.json');

    final data = jsonDecode(jsonString);
    final productList = data['products'];

    ProductModel.items =
        List.from(productList).map((e) => Products.fromJson(e)).toList();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      drawer: Drawer(
        child: Container(
          color: theme.scaffoldBackgroundColor,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
          UserAccountsDrawerHeader(
          decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xff2D2540)
              : const Color(0xffCBB6F6),
        ),
        accountName: Text(
          "Your Shop",
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        accountEmail: Text(
          "yourshop@gmail.com",
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white70
                : Colors.black54,
          ),
        ),
        currentAccountPicture: const CircleAvatar(
          backgroundImage: AssetImage("assets/shop.png"),
        ),
      ),
              ListTile(
                leading: Icon(
                  CupertinoIcons.home,
                  color: theme.iconTheme.color,
                ),
                title: Text(
                  "Home",
                  style: theme.textTheme.titleMedium,
                ),
              ),
              ListTile(
                leading: Icon(
                  CupertinoIcons.profile_circled,
                  color: theme.iconTheme.color,
                ),
                title: Text(
                  "Profile",
                  style: theme.textTheme.titleMedium,
                ),
              ),
              ListTile(
                leading: Icon(
                  CupertinoIcons.settings,
                  color: theme.iconTheme.color,
                ),
                title: Text(
                  "Settings",
                  style: theme.textTheme.titleMedium,
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: ProductModel.items.length,
        itemBuilder: (context, index) {
          final product = ProductModel.items[index];
          return CatalogItem(product: product);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CartPage(),
            ),
          );
        },
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        child: const Icon(
          Icons.shopping_cart,
          size: 40,
        ),
      ),

    );
  }
}