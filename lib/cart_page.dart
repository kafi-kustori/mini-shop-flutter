import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:untitled30/core/store.dart';
import 'package:untitled30/core/mutations.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: VxBuilder(
        mutations: {
          AddMutation,
          RemoveMutation,
          IncreaseMutation,
          DecreaseMutation,
        },
        builder: (context, MyStore store, status) {
          return store.cart.items.isEmpty
              ? const Center(
            child: Text(
              "Nothing to show",
              style: TextStyle(fontSize: 20),
            ),
          )
              : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: store.cart.items.length,
                  itemBuilder: (context, index) {
                    final item = store.cart.items[index];

                    return ListTile(
                      leading: Image.asset(
                        item.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      title: Text(item.name),
                      subtitle: Text(
                        "${item.desc}\nQuantity: ${store.cart.getQuantity(item)}",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.textTheme.bodyMedium?.color
                              ?.withOpacity(0.7),
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              DecreaseMutation(item);
                            },
                            icon: const Icon(
                              Icons.remove_circle_outline,
                            ),
                          ),
                          Text(
                            store.cart.getQuantity(item).toString(),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              IncreaseMutation(item);
                            },
                            icon: const Icon(
                              Icons.add_circle_outline,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${store.cart.totalPrice}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Buying not supported yet"),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Buy"),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}