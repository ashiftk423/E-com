part of 'cart_bloc.dart';

@immutable
sealed class CartState {
  final List<Product>cartItems;
  const CartState({this.cartItems = const[]});
}

final class CartInitial extends CartState {
  const CartInitial() : super(cartItems: const []);
}

final class CartLoaded extends CartState {
  const CartLoaded({required super.cartItems});
}
