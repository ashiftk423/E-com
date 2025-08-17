import 'package:bloc/bloc.dart';
import 'package:e_commerce_bloc/model/prodect.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddToCart>((event, emit) {
      final updatedCart = List<Product>.from(state.cartItems)..add(event.product);
      emit(CartLoaded(cartItems: updatedCart));
    });
    on<RemoveFromCart>((event, emit) {
      final updatedCart = List<Product>.from(state.cartItems)..remove(event.product);
      emit(CartLoaded(cartItems: updatedCart));
    });
  }
}
