import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../data/isar_service.dart';
import 'package:utd_deden_app/features/todo/domain/todo_model.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isarService = locator<IsarService>();

    // 🌸 FEMININE COLORS
    const Color softPink = Color(0xFFFF5DA2);

    const Color babyPink = Color(0xFFFFD6E7);

    const Color darkPink = Color(0xFFC2185B);

    const Color bgPink = Color(0xFFFFF7FB);

    return Scaffold(
      backgroundColor: bgPink,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Column(
          children: [
            Text(
              'ANISA BOOKMARK',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: darkPink,
                fontSize: 20,
              ),
            ),

            Text(
              'ANISA DWI NURHIKMAH • 20123018',
              style: TextStyle(color: Colors.black45, fontSize: 11),
            ),
          ],
        ),
      ),

      body: StreamBuilder<List<Todo>>(
        stream: isarService.listenToBookmarks(),

        builder: (context, snapshot) {
          // 🌸 LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: softPink),
            );
          }

          // 🌸 EMPTY
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Container(
                    padding: const EdgeInsets.all(28),

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      color: Colors.white,

                      boxShadow: [
                        BoxShadow(
                          color: babyPink.withValues(alpha: 0.7),

                          blurRadius: 25,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.favorite_border,
                      size: 70,
                      color: softPink,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'NO BOOKMARK YET',
                    style: TextStyle(
                      color: darkPink,
                      fontWeight: FontWeight.bold,

                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Produk favorit akan tampil di sini 💕',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
            );
          }

          final bookmarks = snapshot.data!;

          return Column(
            children: [
              // 🌸 HEADER CARD
              Container(
                margin: const EdgeInsets.all(20),

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(24),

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
                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        gradient: const LinearGradient(
                          colors: [softPink, Color(0xFFFF9CC5)],
                        ),
                      ),

                      child: const Icon(Icons.favorite, color: Colors.white),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            '${bookmarks.length} ITEMS SAVED',
                            style: const TextStyle(
                              color: darkPink,
                              fontWeight: FontWeight.bold,

                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 4),

                          const Text(
                            'Realtime Isar Database',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🌸 LIST
              Expanded(
                child: ListView.builder(
                  itemCount: bookmarks.length,

                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  itemBuilder: (context, index) {
                    final item = bookmarks[index];

                    final String timeFormatted = DateFormat(
                      'HH:mm',
                    ).format(item.createdAt);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 18),

                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(24),

                        boxShadow: [
                          BoxShadow(
                            color: babyPink.withValues(alpha: 0.45),

                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          // 🌸 IMAGE
                          Container(
                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),

                              color: const Color(0xFFFFF0F6),
                            ),

                            child: Image.network(
                              item.imageUrl,

                              width: 70,
                              height: 70,

                              fit: BoxFit.contain,

                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          // 🌸 INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  item.title,

                                  maxLines: 2,

                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(
                                    color: darkPink,

                                    fontWeight: FontWeight.bold,

                                    fontSize: 14,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.access_time_rounded,

                                      color: softPink,

                                      size: 14,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      timeFormatted,

                                      style: const TextStyle(
                                        color: Colors.black54,

                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,

                                    vertical: 5,
                                  ),

                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),

                                    gradient: const LinearGradient(
                                      colors: [softPink, Color(0xFFFFA6C9)],
                                    ),
                                  ),

                                  child: const Text(
                                    'SAVED 💕',

                                    style: TextStyle(
                                      color: Colors.white,

                                      fontWeight: FontWeight.bold,

                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // 🌸 DELETE
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              color: Colors.white,

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pinkAccent.withValues(
                                    alpha: 0.3,
                                  ),

                                  blurRadius: 12,
                                ),
                              ],
                            ),

                            child: IconButton(
                              icon: const Icon(
                                Icons.delete_outline_rounded,

                                color: Colors.pinkAccent,
                              ),

                              onPressed: () {
                                isarService.deleteBookmark(item.id);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: darkPink,

                                    behavior: SnackBarBehavior.floating,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),

                                    content: const Text(
                                      'Bookmark deleted 💔',

                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
