import 'package:flutter/material.dart';
import '../../../../core/di/injection.dart';
import 'package:utd_deden_app/features/todo/data/isar_service.dart';
import '../../domain/product_service.dart';
import '../../domain/product_model.dart';

class DetailPage extends StatelessWidget {
  final String productId;

  const DetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final productService = locator<ProductService>();
    final isarService = locator<IsarService>();

    // 🌸 FEMININE COLORS
    const Color bgPink = Color(0xFFFFF3F8);
    const Color softPink = Color(0xFFFF5DA2);
    const Color babyPink = Color(0xFFFFC1DD);
    const Color darkPink = Color(0xFFC2185B);

    return Scaffold(
      backgroundColor: bgPink,

      // 🌸 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: darkPink,

        title: const Text(
          "ANISA DWI NURHIKMAH",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: darkPink,
          ),
        ),
      ),

      body: FutureBuilder<Product?>(
        future: productService.fetchProductDetail(productId),

        builder: (context, snapshot) {
          // 🌸 LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: softPink),
            );
          }

          // 🌸 ERROR
          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text(
                "FAILED LOAD DATA",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          final product = snapshot.data!;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // 🌸 IMAGE CARD
                      Stack(
                        children: [
                          Container(
                            height: 340,
                            width: double.infinity,

                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.white, Color(0xFFFFE4F1)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),

                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.all(20),

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),

                                  boxShadow: [
                                    BoxShadow(
                                      color: babyPink.withValues(alpha: 0.7),
                                      blurRadius: 30,
                                      spreadRadius: -5,
                                    ),
                                  ],
                                ),

                                child: Image.network(
                                  product.image,
                                  height: 240,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),

                          // 🌸 SALE BADGE
                          Positioned(
                            top: 20,
                            left: 20,

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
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
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // 🌸 DETAIL CONTENT
                      Padding(
                        padding: const EdgeInsets.all(22),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 12),

                            // 🌸 PRICE
                            const Text(
                              "Rp249.000",
                              style: TextStyle(
                                color: softPink,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Seller : ANISA DWI NURHIKMAH (20123018)",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 12,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Divider(color: babyPink, thickness: 1),

                            const SizedBox(height: 15),

                            const Text(
                              "DESCRIPTION",
                              style: TextStyle(
                                color: darkPink,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Produk cantik dengan kualitas premium, desain elegan, dan tampilan modern yang cocok untuk gaya fashionable masa kini.",
                              style: TextStyle(
                                color: Colors.black54,
                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // 🌸 FEATURE
                            _buildFeatureInfo(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🌸 BOTTOM BUTTON
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  boxShadow: [
                    BoxShadow(
                      color: babyPink.withValues(alpha: 0.4),
                      blurRadius: 15,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    _iconButton(Icons.favorite_border),

                    const SizedBox(width: 10),

                    Expanded(
                      child: SizedBox(
                        height: 58,

                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [softPink, babyPink],
                            ),

                            borderRadius: BorderRadius.circular(18),

                            boxShadow: [
                              BoxShadow(
                                color: babyPink.withValues(alpha: 0.7),
                                blurRadius: 20,
                              ),
                            ],
                          ),

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,

                              shadowColor: Colors.transparent,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),

                            onPressed: () async {
                              await isarService.saveBookmark(
                                product.name,
                                product.image,
                              );

                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("SUCCESS SAVE")),
                                );
                              }
                            },

                            child: const Text(
                              "SHOP NOW",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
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

  // 🌸 ICON BUTTON
  Widget _iconButton(IconData icon) {
    const Color babyPink = Color(0xFFFFC1DD);
    const Color softPink = Color(0xFFFF5DA2);

    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: babyPink, width: 1.5),
      ),

      child: Icon(icon, color: softPink),
    );
  }

  // 🌸 FEATURE INFO
  Widget _buildFeatureInfo() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,

      children: [
        _FeatureItem(Icons.verified, "PREMIUM"),
        _FeatureItem(Icons.favorite, "BEAUTY"),
        _FeatureItem(Icons.security, "SAFE"),
      ],
    );
  }
}

// 🌸 FEATURE ITEM
class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureItem(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    const Color softPink = Color(0xFFFF5DA2);

    return Column(
      children: [
        Icon(icon, color: softPink, size: 28),

        const SizedBox(height: 6),

        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
