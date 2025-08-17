import 'package:e_commerce_bloc/cartlogic/bloc/cart_bloc.dart';
import 'package:e_commerce_bloc/model/prodect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    final isSmallScreen = screenWidth < 380;
    
    // Responsive values based on screen size
    final appBarPadding = isSmallScreen ? 12.0 : 18.0;
    final titleFontSize = isSmallScreen ? 20.0 : 24.0;
    final imageHeight = screenHeight * (isSmallScreen ? 0.25 : 0.35);
    final containerPadding = isSmallScreen ? 12.0 : 20.0;
    final productNameSize = isSmallScreen ? 22.0 : 26.0;
    final priceSize = isSmallScreen ? 24.0 : 28.0;
    
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF6A5ACD), Color(0xFF9370DB)],
              ),
            ),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                
                Padding(
                  padding: EdgeInsets.all(appBarPadding),
                  child: Row(
                      
        
                    
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                      SizedBox(width: isSmallScreen ? 12 : 16),
                      Flexible(
                        child: Text(
                          "Product Details",
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      
                      const Spacer(),
                      const Spacer(),

                      const Spacer(),
                      const Spacer(),  
                      const Spacer(),
                      const Spacer(),
                      
                      BlocBuilder<CartBloc, CartState>(
                        
                        builder: (context, state) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: Stack(
                                children: [
                                  const Icon(Icons.shopping_cart, color: Colors.white),
                                  if (state.cartItems.isNotEmpty)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 16,
                                          minHeight: 16,
                                        ),
                                        child: Text(
                                          "${state.cartItems.length}",
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                // Product Details Content
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Image
                          Container(
                            height: imageHeight,
                            width: double.infinity,
                            margin: EdgeInsets.all(containerPadding),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 2,
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                              image: DecorationImage(
                                image: NetworkImage(product.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Product Info
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: containerPadding),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Name
                                Text(
                                  product.name,
                                  style: TextStyle(
                                    fontSize: productNameSize,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF2D3748),
                                  ),
                                ),
                                SizedBox(height: isSmallScreen ? 6 : 8),
                                // Product Price
                                Text(
                                  "\$${product.price.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: priceSize,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF6A5ACD),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                // Rating Section
                                Row(
                                  children: [
                                    Row(
                                      children: List.generate(5, (index) {
                                        return Icon(
                                          index < 4 ? Icons.star : Icons.star_border,
                                          color: Colors.amber,
                                          size: 24,
                                        );
                                      }),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      "4.0 (128 reviews)",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                // Description Section
                                const Text(
                                  "Description",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  product.description,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                    height: 1.6,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                // Features Section
                                const Text(
                                  "Features",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _buildFeatureItem("✅ High Quality Materials"),
                                _buildFeatureItem("✅ Fast Shipping"),
                                _buildFeatureItem("✅ 30-Day Return Policy"),
                                _buildFeatureItem("✅ 1-Year Warranty"),
                                const SizedBox(height: 30),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Add to Cart Button
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Quantity Selector
                      // Container(
                      //   decoration: BoxDecoration(
                      //     border: Border.all(color: Colors.grey[300]!),
                      //     borderRadius: BorderRadius.circular(12),
                      //   ),
                      //   child: Row(
                      //     children: [
                      //       IconButton(
                      //         icon: const Icon(Icons.remove),
                      //         onPressed: () {},
                      //       ),
                      //       const Text(
                      //         "1",
                      //         style: TextStyle(
                      //           fontSize: 18,
                      //           fontWeight: FontWeight.bold,
                      //         ),
                      //       ),
                      //       IconButton(
                      //         icon: const Icon(Icons.add),
                      //         onPressed: () {},
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // const SizedBox(width: 16),
                      // Add to Cart Button
                      Expanded(
                        child: SizedBox(
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CartBloc>().add(AddToCart(product));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${product.name} added to cart!"),
                                  duration: const Duration(seconds: 2),
                                  backgroundColor: const Color(0xFF6A5ACD),
                                  action: SnackBarAction(
                                    label: "VIEW CART",
                                    textColor: Colors.white,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6A5ACD),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 2,
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.shopping_cart, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  "Add to Cart",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        feature,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey[600],
        ),
      ),
    );
  }
}
