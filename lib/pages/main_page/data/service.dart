import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'model.dart';

class ZikirService {
  static const _key = 'zikir_list';

  // Listeyi kaydet
  static Future<void> saveList(List<ZikirItem> list) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = list.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_key, encoded);
  }

  // Listeyi yükle
  static Future<List<ZikirItem>> loadList() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key);
    if (raw == null) return [];
    return raw.map((e) => ZikirItem.fromJson(jsonDecode(e))).toList();
  }

  // Tek item güncelle (sayaç değişince)
  static Future<void> updateItem(int index, ZikirItem item) async {
    final list = await loadList();
    if (index < 0 || index >= list.length) return;
    list[index] = item;
    await saveList(list);
  }
}
