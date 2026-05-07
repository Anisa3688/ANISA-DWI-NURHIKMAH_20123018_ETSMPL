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

    // 🔥 FUTURISTIC COLORS
    const Color bgColor = Color(0xFF070B14);
    const Color neonBlue = Color(0xFF00E5FF);
    const Color neonPurple = Color(0xFF7F00FF);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'CYBER BOOKMARK',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            Text(
              'DEDEN TIO • 20123009',
              style: TextStyle(color: Colors.white38, fontSize: 10),
            ),
          ],
        ),
      ),

      body: StreamBuilder<List<Todo>>(
        stream: isarService.listenToBookmarks(),
        builder: (context, snapshot) {
          // 🔄 LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: neonBlue),
            );
          }

          // ❌ EMPTY
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: neonBlue.withValues(alpha: 0.4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: neonBlue.withValues(alpha: 0.4),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.bookmark_border_rounded,
                      size: 70,
                      color: neonBlue,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'NO DATA SAVED',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Bookmark produk akan muncul di sini',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            );
          }

          final bookmarks = snapshot.data!;

          return Column(
            children: [
              // 🔥 HEADER INFO
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: neonBlue.withValues(alpha: 0.3)),
                  gradient: LinearGradient(
                    colors: [
                      neonPurple.withValues(alpha: 0.15),
                      neonBlue.withValues(alpha: 0.08),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: neonBlue.withValues(alpha: 0.2),
                      blurRadius: 20,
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
                          colors: [neonPurple, neonBlue],
                        ),
                      ),
                      child: const Icon(
                        Icons.bookmarks_rounded,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${bookmarks.length} ITEMS SAVED',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Realtime Isar Database',
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 🔥 LIST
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
                        borderRadius: BorderRadius.circular(22),
                        color: Colors.white.withValues(alpha: 0.03),
                        border: Border.all(
                          color: neonBlue.withValues(alpha: 0.25),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: neonPurple.withValues(alpha: 0.15),
                            blurRadius: 25,
                            spreadRadius: -5,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          // 🔥 IMAGE
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: neonBlue.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Image.network(
                              item.imageUrl,
                              width: 70,
                              height: 70,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.broken_image,
                                color: Colors.white38,
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          // 🔥 INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.access_time_rounded,
                                      color: neonBlue,
                                      size: 14,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      timeFormatted,
                                      style: const TextStyle(
                                        color: Colors.white54,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      colors: [neonPurple, neonBlue],
                                    ),
                                  ),
                                  child: const Text(
                                    'SAVED',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // 🔥 DELETE BUTTON
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.redAccent.withValues(alpha: 0.4),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.redAccent.withValues(
                                    alpha: 0.3,
                                  ),
                                  blurRadius: 15,
                                ),
                              ],
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.delete_forever_rounded,
                                color: Colors.redAccent,
                              ),
                              onPressed: () {
                                isarService.deleteBookmark(item.id);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.black,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    content: const Text(
                                      'Bookmark deleted',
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
