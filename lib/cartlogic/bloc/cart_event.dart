part of 'cart_bloc.dart';

@immutable
sealed class CartEvent {}

final class AddToCart extends CartEvent{
Product product;
  AddToCart(this.product);
}

final class RemoveFromCart extends CartEvent{
    final Product product;
    RemoveFromCart(this.product);
}