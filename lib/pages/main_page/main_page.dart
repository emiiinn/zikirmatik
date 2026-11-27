import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:zikirmatik/pages/count_page.dart';
import 'package:zikirmatik/pages/main_page/data/model.dart';
import 'package:zikirmatik/pages/main_page/data/service.dart';

// ── Renk Paleti ──────────────────────────────────────────────────────────────
const Color kBackground = Color(0xFFFDF6F0); // kırık beyaz / krem
const Color kDustyRose = Color(0xFFC9848A); // gül kurusu
const Color kDustyRoseLight = Color(0xFFE8B4B8); // açık gül kurusu
const Color kSage = Color(0xFF8FAF8E); // adaçayı yeşili
const Color kSageLight = Color(0xFFB8CEAB); // açık adaçayı
const Color kCardBg = Color(0xFFD4878D); // kart arka planı (gül kurusu koyu)
const Color kTextDark = Color(0xFF5A3E3F); // koyu metin
const Color kTextLight = Color(0xFFFDF6F0); // açık metin
const Color kSubtext = Color(0xFF9A7070); // ikincil metin
// ─────────────────────────────────────────────────────────────────────────────

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // sayfa yazılırken verileri çeker
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final list = await ZikirService.loadList();
    if (!mounted) return;
    setState(() => itemList = List.from(list));
  }

  // ── Yeni zikir ekleme ────────────────────────────────────────────────────
  void _addNewItem(int index) async {
    final newItem = ZikirItem(name: itemNameList[index], number: 0);
    setState(() => itemList.add(newItem));
    await ZikirService.saveList(itemList);

    final int i = itemList.length;
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CountPage(
          index: i - 1,
          title: itemList[i - 1].name,
          storedNumber: itemList[i - 1].number,
        ),
      ),
    ).then((_) => _loadData());
  }

  // ____ Zikir Silme_____________________________
  void _deleteItem(int index) async {
    setState(() => itemList.removeAt(index));
    await ZikirService.saveList(itemList);
  }

  // ── Dialog ───────────────────────────────────────────────────────────────
  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        int selected = -1;

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setDialogState) {
            return Dialog(
              backgroundColor: kBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: const BorderSide(color: kSage, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Başlık
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 22,
                          decoration: BoxDecoration(
                            color: kSage,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Yeni Zikir Ekle',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: kTextDark,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Eklemek istediğin zikri seç',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: kSubtext,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ── Yatay liste
                    SizedBox(
                      height: 44,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: itemNameList.length,
                        itemBuilder: (_, index) {
                          final bool isSelected = selected == index;
                          return GestureDetector(
                            onTap: () {
                              setDialogState(() {
                                selected = isSelected ? -1 : index;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeInOut,
                              alignment: Alignment.center,
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? kSage : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isSelected ? kSage : kDustyRoseLight,
                                  width: 1.5,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: kSage.withOpacity(0.25),
                                          blurRadius: 6,
                                          offset: const Offset(0, 3),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: Text(
                                itemNameList[index],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected ? Colors.white : kSubtext,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Ekle butonu
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: selected == -1
                              ? kDustyRoseLight
                              : kDustyRose,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        onPressed: selected == -1
                            ? null
                            : () => _addNewItem(selected),
                        child: const Text(
                          'Ekle',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      // ── AppBar
      appBar: AppBar(
        backgroundColor: kBackground,
        elevation: 0,
        centerTitle: true,
        title: Column(
          children: [
            Text(
              'zikirmatik',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: kTextDark,
                letterSpacing: 1.2,
              ),
            ),
            Container(
              width: 36,
              height: 2,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                color: kDustyRose,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Text(
              '${itemList.length} zikir',
              style: TextStyle(
                fontSize: 12,
                color: kSubtext,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),

      // ── FAB
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: kDustyRose,
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.add_rounded, size: 22),
        label: const Text(
          'Zikir Ekle',
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // ── Gövde
      body: itemList.isEmpty
          ? _buildEmptyState()
          : Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.05,
                ),
                itemCount: itemList.length,
                itemBuilder: (_, index) {
                  return _ZikirCard(
                    item: itemList[index],
                    onDelete: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          backgroundColor: kBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: const BorderSide(
                              color: kDustyRose,
                              width: 1.5,
                            ),
                          ),
                          title: const Text(
                            'Zikiri sil',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: kTextDark,
                            ),
                          ),
                          content: Text(
                            '"${itemList[index].name}" zikiri listeden silinsin mi?',
                            style: const TextStyle(
                              fontSize: 14,
                              color: kSubtext,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                'Vazgeç',
                                style: TextStyle(color: kSubtext),
                              ),
                            ),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: kDustyRose,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                _deleteItem(index);
                              },
                              child: const Text('Sil'),
                            ),
                          ],
                        ),
                      );
                    },
                    onTap: () {
                      log('$index basıldı');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CountPage(
                            index: index,
                            title: itemList[index].name,
                            storedNumber: itemList[index].number,
                          ),
                        ),
                      ).then((_) => _loadData());
                    },
                  );
                },
              ),
            ),
    );
  }

  // ── Boş durum ekranı
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: kDustyRoseLight.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border_rounded,
              size: 36,
              color: kDustyRose,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Henüz zikir eklemediniz',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: kTextDark,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Başlamak için "Zikir Ekle" butonuna dokun',
            style: TextStyle(fontSize: 13, color: kSubtext),
          ),
        ],
      ),
    );
  }
}

// ── Zikir Kartı ───────────────────────────────────────────────────────────────
class _ZikirCard extends StatelessWidget {
  final ZikirItem item;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _ZikirCard({
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onDelete,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [kCardBg, kDustyRose],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kDustyRose.withOpacity(0.28),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Dekoratif daire
            Positioned(
              top: -14,
              right: -14,
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              left: -10,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            // İçerik
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // İkon
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.favorite_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  // Metin
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: kTextLight,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '${item.number}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Opacity(
                            opacity: 0.7,
                            child: const Text(
                              'kez',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
