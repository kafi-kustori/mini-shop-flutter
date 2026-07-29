import 'package:velocity_x/velocity_x.dart';
import 'package:untitled30/core/store.dart';
import 'package:untitled30/products.dart';

class AddMutation extends VxMutation<MyStore> {
  final Products product;
  final int quantity;

  AddMutation(this.product, {this.quantity = 1});

  @override
  perform() {
    store!.cart.add(product, quantity: quantity);
  }
}

class RemoveMutation extends VxMutation<MyStore> {
  final Products product;

  RemoveMutation(this.product);

  @override
  perform() {
    store!.cart.remove(product);
  }
}

class IncreaseMutation extends VxMutation<MyStore> {
  final Products product;

  IncreaseMutation(this.product);

  @override
  perform() {
    store!.cart.increaseQuantity(product);
  }
}

class DecreaseMutation extends VxMutation<MyStore> {
  final Products product;

  DecreaseMutation(this.product);

  @override
  perform() {
    store!.cart.decreaseQuantity(product);
  }
}