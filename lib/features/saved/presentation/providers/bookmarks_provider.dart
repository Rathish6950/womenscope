import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkItem {
  const BookmarkItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.savedAt,
  });

  final String id;
  final String type; // e.g., 'Article', 'Law', 'Right', 'Resource'
  final String title;
  final String subtitle;
  final String savedAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'title': title,
        'subtitle': subtitle,
        'savedAt': savedAt,
      };

  factory BookmarkItem.fromJson(Map<String, dynamic> json) => BookmarkItem(
        id: json['id'] as String? ?? '',
        type: json['type'] as String? ?? 'Article',
        title: json['title'] as String? ?? '',
        subtitle: json['subtitle'] as String? ?? '',
        savedAt: json['savedAt'] as String? ?? '',
      );
}

class BookmarksNotifier extends StateNotifier<List<BookmarkItem>> {
  BookmarksNotifier() : super(const []) {
    _load();
  }

  static const String _prefKey = 'ws_bookmarks_v1';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_prefKey) ?? [];
    state = raw
        .map((e) => BookmarkItem.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> _persist(List<BookmarkItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _prefKey,
      items.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  bool isSaved(String id) => state.any((e) => e.id == id);

  Future<void> toggle(BookmarkItem item) async {
    final exists = isSaved(item.id);
    final updated = exists
        ? state.where((e) => e.id != item.id).toList()
        : [item, ...state];
    state = updated;
    await _persist(updated);
  }

  Future<void> remove(String id) async {
    final updated = state.where((e) => e.id != id).toList();
    state = updated;
    await _persist(updated);
  }
}

final bookmarksProvider =
    StateNotifierProvider<BookmarksNotifier, List<BookmarkItem>>(
  (ref) => BookmarksNotifier(),
);
