import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../cubit/product_cubit.dart';
import '../cubit/product_state.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 🌸 FEMININE PINK STYLE
    const Color bgColor = Color(0xFFFFF0F6);
    const Color softPink = Color(0xFFFF4FA3);
    const Color babyPink = Color(0xFFFFB6D9);
    const Color darkPink = Color(0xFFC2185B);

    return Scaffold(
      backgroundColor: bgColor,

      // 🌸 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'ANISA DWI NURHIKMAH',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: 1,
                color: darkPink,
              ),
            ),
            Text(
              'NIM 20123009',
              style: TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: darkPink),
            onPressed: () => context.push('/todo'),
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: darkPink),
            onPressed: () => context.push('/native'),
          ),
        ],
      ),

      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          // 🌸 LOADING
          if (state is ProductLoading) {
            return const Center(
              child: CircularProgressIndicator(color: softPink),
            );
          }

          // 🌸 SUCCESS
          if (state is ProductLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final item = state.products[index];

                return GestureDetector(
                  onTap: () => context.push('/detail/${item.id}'),

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.white, Color(0xFFFFE4F1)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),

                      borderRadius: BorderRadius.circular(25),

                      boxShadow: [
                        BoxShadow(
                          color: babyPink.withValues(alpha: 0.5),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        // 🌸 PRODUCT IMAGE
                        Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: babyPink, width: 2),
                          ),

                          child: Image.network(
                            item.image,
                            width: 85,
                            height: 85,
                            fit: BoxFit.contain,

                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image, color: softPink),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // 🌸 PRODUCT INFO
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                "Product ID : ${item.id}",
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black45,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // 🌸 PRICE
                              const Text(
                                "Rp249.000",
                                style: TextStyle(
                                  color: softPink,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // 🌸 BADGE
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),

                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [softPink, babyPink],
                                  ),

                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: const Text(
                                  "SALE 10%",
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(Icons.favorite, color: softPink, size: 22),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          // 🌸 ERROR
          if (state is ProductError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),

      // 🌸 FLOATING BUTTON
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [softPink, babyPink]),

          borderRadius: BorderRadius.circular(30),

          boxShadow: [
            BoxShadow(color: babyPink.withValues(alpha: 0.7), blurRadius: 15),
          ],
        ),

        child: FloatingActionButton.extended(
          backgroundColor: Colors.transparent,
          elevation: 0,

          onPressed: () => context.push('/crypto'),

          icon: const Icon(Icons.shopping_bag, color: Colors.white),

          label: const Text(
            'CRYPTO',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
