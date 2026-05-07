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

    // 🔥 FUTURISTIC COLOR
    const Color bgColor = Color(0xFF070B14);
    const Color neonBlue = Color(0xFF00E5FF);
    const Color neonPurple = Color(0xFF7F00FF);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text(
          "DEDEN TIO",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<Product?>(
        future: productService.fetchProductDetail(productId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: neonBlue),
            );
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text(
                "ERROR LOAD DATA",
                style: TextStyle(color: Colors.redAccent),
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
                      // 🔥 IMAGE + GLOW + BADGE
                      Stack(
                        children: [
                          Container(
                            height: 320,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.03),
                            ),
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: neonBlue.withValues(alpha: 0.4),
                                      blurRadius: 40,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Image.network(
                                  product.image,
                                  height: 250,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),

                          // 🔥 BADGE
                          Positioned(
                            top: 20,
                            left: 20,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [neonPurple, neonBlue],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "DISKON 10%",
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

                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // 🔥 PRICE GLOW
                            Text(
                              "Rp249.000",
                              style: TextStyle(
                                color: neonBlue,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(color: neonBlue, blurRadius: 15),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Seller: DEDEN TIO (20123009)",
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: 12,
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Divider(color: Colors.white12),

                            const SizedBox(height: 10),

                            const Text(
                              "DESKRIPSI",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Produk berkualitas tinggi dengan desain futuristik dan performa maksimal.",
                              style: TextStyle(
                                color: Colors.white54,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 25),

                            _buildFeatureInfo(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🔥 BOTTOM BUTTON CYBER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.03),
                  border: Border(top: BorderSide(color: Colors.white10)),
                ),
                child: Row(
                  children: [
                    _iconButton(Icons.chat_bubble_outline),
                    const SizedBox(width: 10),

                    Expanded(
                      child: SizedBox(
                        height: 55,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [neonPurple, neonBlue],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: neonBlue.withValues(alpha: 0.6),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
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
                              "BUY NOW",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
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

  Widget _iconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _buildFeatureInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _FeatureItem(Icons.verified, "ORI"),
        _FeatureItem(Icons.flash_on, "FAST"),
        _FeatureItem(Icons.security, "SECURE"),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureItem(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    const Color neonBlue = Color(0xFF00E5FF);

    return Column(
      children: [
        Icon(icon, color: neonBlue),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white)),
      ],
    );
  }
}
