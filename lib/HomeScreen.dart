import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Cart_Screen.dart';
import 'cubit/Cart_cubit.dart';
import 'cubit/Cart_states.dart';
import 'cubit/products_cubit.dart';
import 'cubit/products_states.dart';
import 'models/product.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = "home";

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers:
      [
        BlocProvider(create: (context) => ProductsCubit()..getProducts()),
        BlocProvider(create: (context) => CartCubit()),
      ],
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 100,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0,top: 16),
            child: Image.asset("assets/images/logo.png",
            ),
          ),
          actions: [
            BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                int count = 0;
                if (state is CartUpdated) {
                  count = state.cartItems.length;
                }
                return Stack(
                  children: [
                    IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, CartScreen.routeName,arguments:
                            context.read<CartCubit>().cartItems
                          );
                        },
                        icon: const ImageIcon(AssetImage("assets/images/shoppingbasket.png"), color: Color(0xFF004AAC))
                    ),
                    if (count > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.red,
                          child: Text('$count', style: TextStyle(fontSize: 10, color: Colors.white)),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              SizedBox(height: 24,),
              Text("Recommendations",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              ),
              Expanded(
                child: BlocBuilder<ProductsCubit, ProductsState>(
                  builder: (context, state) {
                    if (state is ProductsLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (state is ProductsError) {

                      print(state.message);
                      return Center(
                        child: Text(state.message),
                      );
                    }
                    if (state is ProductsSuccess) {
                      return GridView.builder(
                        padding: const EdgeInsets.all(10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 40,
                          childAspectRatio: .692,
                        ),
                        itemCount: state.products.length,
                        itemBuilder: (context, index) {
                          final product = state.products[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFEBEBEB),
                                ),
                                width: double.infinity,
                              height: 114,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                                      child: Image.network(
                                        product.image!,
                                        fit: BoxFit.contain,
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                                        },
                                        errorBuilder: (context, error, stackTrace) {
                                          return const Center(
                                            child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                product.description!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                             ),
                              Text("⭐ ${product.rating!.rate} (${product.rating!.count} reviews)",
                              style: TextStyle(
                                color: Color(0xFF6F7C8E),
                              ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("\$${product.price!.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  )
                                  ),
                                  IconButton(onPressed: (){
                                    context.read<CartCubit>().addToCart(product);
                                  },
                                      icon: ImageIcon(AssetImage("assets/images/addtocart.png"),color: Color(0xFF004AAC),))
                                ],
                              )

                            ],
                          );
                        },
                      );
                    }
                    return const Center(child: Text("No products available"));
                  }
                  ,
                ),
              )
            ]
          ),
        ),
      ),
    );
  }
}
