
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../providers/wishlist_provider.dart';
import 'detail.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const Color purple = Color(0xFF9875B9);
  static const Color darkPurple = Color(0xFF654A7E);
  static const Color background = Color(0xFFFFF8FC);

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        final List<Food> wishlistFoods = foodList.where((food) {
          return wishlistProvider.isInWishlist(food);
        }).toList();

        return Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: background,
            elevation: 0,
            title: const Text(
              'My Wishlist',
              style: TextStyle(
                color: darkPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: wishlistFoods.isEmpty
              ? Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.bookmark_border,
                    size: 85,
                    color: purple,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Wishlist Masih Kosong',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Simpan makanan yang ingin kamu coba '
                        'dan temukan kembali di sini!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          )
              : ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: wishlistFoods.length,
            itemBuilder: (context, index) {
              final food = wishlistFoods[index];

              return Card(
                color: Colors.white,
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return DetailScreen(food: food);
                        },
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        food.imageAsset,
                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 170,
                            width: double.infinity,
                            color: const Color(0xFFEADCF5),
                            child: const Icon(
                              Icons.restaurant,
                              size: 55,
                              color: purple,
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    food.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: darkPurple,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    food.origin,
                                    style: const TextStyle(
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    food.category,
                                    style: const TextStyle(
                                      color: purple,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                wishlistProvider.toggleWishlist(food);
                              },
                              icon: const Icon(
                                Icons.bookmark,
                                color: Colors.amber,
                                size: 28,
                              ),
                              tooltip: 'Hapus dari Wishlist',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
