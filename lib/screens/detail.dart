
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/food.dart';
import '../providers/fav_prov.dart';
import '../providers/wishlist_provider.dart';

class DetailScreen extends StatefulWidget {
  final Food food;

  const DetailScreen({
    super.key,
    required this.food,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  static const Color purple = Color(0xFF9875B9);
  static const Color darkPurple = Color(0xFF654A7E);
  static const Color background = Color(0xFFFFF8FC);

  final TextEditingController _noteController = TextEditingController();

  bool _isLoadingNote = true;
  bool _isSavingNote = false;
  bool _isAddingNote = false;

  String _savedNote = '';

  String get _noteKey => 'food_note_${widget.food.name}';

  @override
  void initState() {
    super.initState();
    _loadNote();
  }

  Future<void> _loadNote() async {
    final prefs = await SharedPreferences.getInstance();
    final note = prefs.getString(_noteKey) ?? '';

    if (!mounted) return;

    setState(() {
      _savedNote = note;
      _isLoadingNote = false;
    });
  }

  void _startAddingNote() {
    setState(() {
      _noteController.clear();
      _isAddingNote = true;
    });
  }

  void _editNote() {
    setState(() {
      _noteController.text = _savedNote;
      _isAddingNote = true;
    });
  }

  Future<void> _saveNote() async {
    final note = _noteController.text.trim();

    if (note.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Catatan tidak boleh kosong.'),
        ),
      );
      return;
    }

    setState(() {
      _isSavingNote = true;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_noteKey, note);

    if (!mounted) return;

    setState(() {
      _savedNote = note;
      _isAddingNote = false;
      _isSavingNote = false;
      _noteController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Catatan berhasil disimpan!'),
        backgroundColor: darkPurple,
      ),
    );
  }

  Future<void> _deleteNote() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_noteKey);

    if (!mounted) return;

    setState(() {
      _savedNote = '';
      _isAddingNote = false;
      _noteController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Catatan berhasil dihapus.'),
        backgroundColor: darkPurple,
      ),
    );
  }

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

  Widget buildPersonalNote() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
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
          const Row(
            children: [
              Icon(Icons.edit_note, color: purple, size: 25),
              SizedBox(width: 8),
              Text(
                'Catatan Pribadi',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: darkPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Tuliskan pengalaman, pendapat, atau hal menarik tentang makanan ini.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 15),

          if (_isLoadingNote)
            const Center(
              child: CircularProgressIndicator(),
            )
          else if (_isAddingNote) ...[
            TextField(
              controller: _noteController,
              maxLines: 4,
              maxLength: 300,
              decoration: InputDecoration(
                hintText: 'Contoh: Saya suka makanan ini karena...',
                filled: true,
                fillColor: background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xFFE5D5EF),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: purple,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isSavingNote ? null : _saveNote,
                    icon: _isSavingNote
                        ? const SizedBox(
                      width: 17,
                      height: 17,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(Icons.save),
                    label: Text(
                      _isSavingNote ? 'Menyimpan...' : 'Simpan',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: _isSavingNote
                      ? null
                      : () {
                    setState(() {
                      _isAddingNote = false;
                      _noteController.clear();
                    });
                  },
                  child: const Text(
                    'Batal',
                    style: TextStyle(color: darkPurple),
                  ),
                ),
              ],
            ),
          ] else if (_savedNote.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFE5D5EF),
                ),
              ),
              child: Text(
                _savedNote,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _editNote,
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: purple,
                      side: const BorderSide(color: purple),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _deleteNote,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Hapus'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent),
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFE5D5EF),
                ),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.note_add_outlined,
                    color: purple,
                    size: 35,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Belum ada catatan pribadi.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _startAddingNote,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Catatan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FavoriteProvider, WishlistProvider>(
      builder: (context, favoriteProvider, wishlistProvider, child) {
        final bool isFavorite =
        favoriteProvider.isFavorite(widget.food);
        final bool isInWishlist =
        wishlistProvider.isInWishlist(widget.food);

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
                      favoriteProvider.toggleFavorite(widget.food);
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
                      wishlistProvider.toggleWishlist(widget.food);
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
                    widget.food.imageAsset,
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
                          widget.food.category,
                          style: const TextStyle(
                            color: darkPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        widget.food.name,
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
                            widget.food.origin,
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
                        widget.food.description,
                        Icons.info_outline,
                      ),
                      buildInfo(
                        'Bahan Utama',
                        widget.food.ingredients,
                        Icons.restaurant_menu,
                      ),
                      buildInfo(
                        'Cita Rasa',
                        widget.food.taste,
                        Icons.favorite_outline,
                      ),
                      buildInfo(
                        'Sejarah Makanan',
                        widget.food.history,
                        Icons.auto_stories,
                      ),
                      buildPersonalNote(),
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
