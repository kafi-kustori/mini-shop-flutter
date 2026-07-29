import 'package:flutter/material.dart';
import 'package:untitled30/products.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:untitled30/core/store.dart';
import 'package:untitled30/core/mutations.dart';

class AddToCart extends StatefulWidget {
  final Products product;

  const AddToCart({super.key, required this.product});

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  Future<int?> _showQuantityDialog(BuildContext context) async {
    int selectedQuantity = 1;

    return showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Select Quantity"),
          content: StatefulBuilder(
            builder: (context, setDialogState) {
              return DropdownButton<int>(
                value: selectedQuantity,
                isExpanded: true,
                items: List.generate(10, (index) => index + 1)
                    .map(
                      (qty) => DropdownMenuItem(
                    value: qty,
                    child: Text(qty.toString()),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  setDialogState(() {
                    selectedQuantity = value!;
                  });
                },
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, selectedQuantity),
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return VxBuilder(
      mutations: {AddMutation, RemoveMutation},
      builder: (context, MyStore store, status) {
        final bool isInCart = store.cart.contains(widget.product);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: 160,
          height: 50,
          child: ElevatedButton(
            onPressed: () async {
              if (isInCart) {
                RemoveMutation(widget.product);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${widget.product.name} removed from cart"),
                    duration: const Duration(seconds: 1),
                  ),
                );
              } else {
                final quantity = await _showQuantityDialog(context);

                if (quantity != null) {
                  AddMutation(widget.product, quantity: quantity);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "${widget.product.name} x$quantity added to cart",
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
              isInCart ? Colors.orangeAccent : Colors.deepPurpleAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: isInCart
                  ? const Text(
                "Undo",
                key: ValueKey("undo"),
                style: TextStyle(fontWeight: FontWeight.bold),
              )
                  : const Text(
                "Buy",
                key: ValueKey("buy"),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }
}