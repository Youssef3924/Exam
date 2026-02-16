import 'package:flutter/material.dart';
import 'models/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  static const String routeName = "cart";

  @override
  Widget build(BuildContext context) {
    final Object? args = ModalRoute.of(context)!.settings.arguments;

    List<Product> cartItems = [];
    if (args is List<Product>) {
      cartItems = args;
    } else if (args is List) {
      cartItems = args.map((item) => item as Product).toList();
    }
    double totalPrice = 0;
    for(int i=0;i<cartItems.length;i++){
      totalPrice+=cartItems[i].price!;
    };
    return Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("My Cart"),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: ImageIcon(AssetImage("assets/images/shoppingbasket.png"), color: Color(0xFF004AAC)),
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 4,
                  top: 8,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cartItems.length}', // هيعرض الـ 6 هنا صح
                      style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
       body: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 16.0),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
           Container(
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(12),
             ),
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 24),
               child: Column(children: [

                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text("Items Total",
                       style: TextStyle(
                           color: Color(0xFF959595),
                           fontSize: 16,
                           fontWeight: FontWeight.w400
                       ),
                     ),
                     Text("$totalPrice")
                   ],),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text("Shipping Fee",
                       style: TextStyle(
                           color: Color(0xFF959595),
                           fontSize: 16,
                           fontWeight: FontWeight.w400
                       ),
                     ),
                     Text("Free",
                       style: TextStyle(
                           color: Colors.green
                       ),
                     )
                   ],),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text("Total",
                       style: TextStyle(
                           color: Color(0xFF959595),
                           fontSize: 16,
                           fontWeight: FontWeight.w400
                       ),
                     ),
                     Text("$totalPrice")
                   ],)
               ],),
             ),
           ),

           SizedBox(height: 24,),
           Text("${cartItems.length} Items",
             style: TextStyle(
                 color: Color(0xFF959595),
                 fontSize: 14,
                 fontWeight: FontWeight.w500
             ),
           ),
             cartItems.isEmpty
                 ? const Center(child: Text("Your cart is empty"))
                 : Expanded(
                   child: ListView.builder(
                       itemCount: cartItems.length,
                       itemBuilder: (context, index) {
                   final item = cartItems[index];
                   return Container(
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(12),
                     ),
                     child: Padding(
                       padding: const EdgeInsets.symmetric(vertical: 17.0,horizontal: 16),
                       child: Row(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                         Container(
                           width: 100,
                           height: double.infinity,
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(12),
                             color: Color(0xFFEBEBEB),
                           ),
                           child:Image.network(
                             cartItems[index].image!,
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
                           SizedBox(width: 16,),
                           Column(
                             children: [
                               Text( cartItems[index].category!,
                               style: TextStyle(
                                 color: Colors.black,
                                 fontSize: 16,
                                 fontWeight: FontWeight.w600
                               ),
                               ),

                             ],),
                       ],
                       ),
                     ),
                   );
                   },
                   ),
                 )],),
       )

    );
  }
}
