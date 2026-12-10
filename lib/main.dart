import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const ChessApp());
}

class ChessApp extends StatelessWidget {
  const ChessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'شطرنج واقعي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const RealisticChessScreen(),
    );
  }
}

class RealisticChessScreen extends StatefulWidget {
  const RealisticChessScreen({super.key});

  @override
  State<RealisticChessScreen> createState() => _RealisticChessScreenState();
}

class _RealisticChessScreenState extends State<RealisticChessScreen> {
  // مصفوفة وهمية لتمثيل القطع (لتجربة الشكل فقط)
  List<List<String>> board = [
    ['r', 'n', 'b', 'q', 'k', 'b', 'n', 'r'],
    ['p', 'p', 'p', 'p', 'p', 'p', 'p', 'p'],
    ['', '', '', '', '', '', '', ''],
    ['', '', '', '', '', '', '', ''],
    ['', '', '', '', '', '', '', ''],
    ['', '', '', '', '', '', '', ''],
    ['P', 'P', 'P', 'P', 'P', 'P', 'P', 'P'],
    ['R', 'N', 'B', 'Q', 'K', 'B', 'N', 'R'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // خلفية خشبية داكنة فخمة
      backgroundColor: const Color(0xFF1A110C), 
      appBar: AppBar(
        title: const Text('الشطرنج الواقعي', style: TextStyle(fontFamily: 'serif', fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: const Color(0xFFD4AF37),
      ),
      body: Center(
        child: Container(
          // إطار خشبي خارجي
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF3E2723),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.8),
                blurRadius: 20,
                spreadRadius: 5,
                offset: const Offset(0, 10),
              )
            ],
            border: Border.all(color: const Color(0xFF5D4037), width: 4),
          ),
          child: AspectRatio(
            aspectRatio: 1, // جعل الرقعة مربعة
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                int row = index ~/ 8;
                int col = index % 8;
                bool isDarkSquare = (row + col) % 2 == 1;
                String piece = board[row][col];

                return Container(
                  decoration: BoxDecoration(
                    // تدرج لوني ليعطي إيحاء الخشب الحقيقي
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDarkSquare
                          ? [const Color(0xFF8B5A2B), const Color(0xFF5C3A21)] // خشب غامق
                          : [const Color(0xFFEED09D), const Color(0xFFD4B886)], // خشب فاتح
                    ),
                    border: Border.all(color: Colors.black.withOpacity(0.1), width: 1),
                  ),
                  child: piece.isNotEmpty
                      ? Center(
                          child: _build3DPiece(piece),
                        )
                      : null,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // دالة لرسم القطع بشكل مجسم (بدون صور)
  Widget _build3DPiece(String piece) {
    bool isWhite = piece == piece.toUpperCase();
    IconData icon;
    
    // اختيار الأيقونة المناسبة لكل قطعة
    switch (piece.toLowerCase()) {
      case 'k': icon = Icons.crown; break;
      case 'q': icon = Icons.workspace_premium; break;
      case 'r': icon = Icons.fort; break;
      case 'b': icon = Icons.change_history; break;
      case 'n': icon = Icons.pets; break; // الحصان (أقرب شكل)
      case 'p': icon = Icons.person; break;
      default: icon = Icons.help_outline;
    }

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // ظل قطرة تحت القطعة لتبدو واقفة
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 8,
            offset: const Offset(3, 5), // ظل يميل لليمين وللأسفل
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.2),
            blurRadius: 2,
            offset: const Offset(-1, -1), // لمعة خفيفة
          ),
        ],
      ),
      child: ShaderMask(
        // تأثير معدني على القطع
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isWhite
                ? [Colors.white, Colors.grey[300]!, Colors.grey[500]!] // أبيض لامع
                : [Colors.grey[700]!, Colors.grey[900]!, Colors.black], // أسود لامع
          ).createShader(bounds);
        },
        blendMode: BlendMode.srcIn,
        child: Icon(
          icon,
          size: 40, // حجم القطعة
          color: isWhite ? Colors.white : Colors.black, // اللون الأساسي قبل الشيدر
        ),
      ),
    );
  }
}