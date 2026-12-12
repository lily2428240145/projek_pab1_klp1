
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../providers/fav_prov.dart';
import '../providers/wishlist_provider.dart';

class DetailScreen extends StatelessWidget {
  final Food food;

  const DetailScreen({
    super.key,
    required this.food,
  });

  static const Color purple = Color(0xFF9875B9);
  static const Color darkPurple = Color(0xFF654A7E);
  static const Color background = Color(0xFFFFF8FC);

  Widget buildInfo(String title, String content, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: purple),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: darkPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FavoriteProvider, WishlistProvider>(
      builder: (context, favoriteProvider, wishlistProvider, child) {
        final bool isFavorite = favoriteProvider.isFavorite(food);
        final bool isInWishlist = wishlistProvider.isInWishlist(food);

        return Scaffold(
          backgroundColor: background,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                expandedHeight: 280,
                pinned: true,
                actions: [
                  IconButton(
                    onPressed: () {
                      favoriteProvider.toggleFavorite(food);
                    },
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isFavorite
                          ? Colors.pinkAccent
                          : Colors.white,
                      size: 27,
                    ),
                    tooltip: 'Favorites',
                  ),
                  IconButton(
                    onPressed: () {
                      wishlistProvider.toggleWishlist(food);
                    },
                    icon: Icon(
                      isInWishlist
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      color: isInWishlist
                          ? Colors.amberAccent
                          : Colors.white,
                      size: 27,
                    ),
                    tooltip: 'Wishlist',
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.asset(
                    food.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFEADCF5),
                        child: const Icon(
                          Icons.restaurant,
                          size: 80,
                          color: purple,
                        ),
                      );
                    },
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3DCE9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          food.category,
                          style: const TextStyle(
                            color: darkPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: darkPurple,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: purple,
                            size: 19,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            food.origin,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      buildInfo(
                        'Deskripsi',
                        food.description,
                        Icons.info_outline,
                      ),

                      buildInfo(
                        'Bahan Utama',
                        food.ingredients,
                        Icons.restaurant_menu,
                      ),

                      buildInfo(
                        'Cita Rasa',
                        food.taste,
                        Icons.favorite_outline,
                      ),

                      buildInfo(
                        'Sejarah Makanan',
                        food.history,
                        Icons.auto_stories,
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
