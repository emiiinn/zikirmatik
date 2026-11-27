import 'package:flutter/material.dart';
import 'package:zikirmatik/pages/main_page/data/model.dart';
import 'package:zikirmatik/pages/main_page/data/service.dart';
import 'package:zikirmatik/pages/zikir_page/widgets/count_button.dart';
import 'package:zikirmatik/pages/zikir_page/widgets/number.dart';
import 'package:zikirmatik/pages/zikir_page/widgets/reset_button.dart';

const Color kDustyRose = Color(0xFFC9848A);
const Color kDustyRoseLight = Color(0xFFE8B4B8);
const Color kTextLight = Color(0xFFFDF6F0);

class CountPage extends StatefulWidget {
  final int index;
  final String title;
  final int storedNumber;
  const CountPage({
    super.key,
    required this.title,
    required this.storedNumber,
    required this.index,
  });

  @override
  State<CountPage> createState() => _CountPageState();
}

class _CountPageState extends State<CountPage> {
  late int counter = widget.storedNumber;

  void _increasecounter() {
    setState(() => counter++);

    // Değer artar artmaz veritabanını güncelliyoruz
    ZikirService.updateItem(
      widget.index,
      ZikirItem(name: widget.title, number: counter),
    );
  }

  // ── Sayacı Sıfırlama ve Anında Kaydetme ───────────────────────────────────
  void _resercounter() {
    setState(() => counter = 0);

    // Değer sıfırlanır sıfırlanmaz veritabanını güncelliyoruz
    ZikirService.updateItem(
      widget.index,
      ZikirItem(name: widget.title, number: counter),
    );
  }

  /* @override
  void dispose() {
   ZikirService.updateItem(
      widget.index,
      ZikirItem(name: widget.title, number: counter),
    );
    super.dispose();
  }*/

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/kabe.jpeg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.black.withAlpha(30),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'canım annem 🤍',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: kTextLight,
              letterSpacing: 0.8,
            ),
          ),
        ),
        body: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              bottom: 0,
              right: 0,
              child: CountButton(onTap: _increasecounter),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: ResetButton(onTap: _resercounter),
            ),

            // Zikir adı + sayaç — eski pozisyon korundu
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Zikir adı etiketi
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 44,
                      vertical: 20,
                    ), // 26/11 → 32/14
                    decoration: BoxDecoration(
                      color: kDustyRose.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: kDustyRoseLight.withOpacity(0.4),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        color: kTextLight,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Orijinal Number widget'ı
                  Number(number: counter),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
