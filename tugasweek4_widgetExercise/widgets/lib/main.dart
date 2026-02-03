import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        scrollDirection: Axis.vertical,
        children: const [
          PageOne(),
          PageTwo(),
          PageThree(),
        ],
      ),
    );
  }
}

class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        Widget box(double x, double y) {
          return Positioned(
            left: w * x,
            top: h * y,
            child: Container(
              width: 50,
              height: 50,
              color: Colors.red,
            ),
          );
        }

        return Stack(
          children: [
            box(0.1, 0.1),
            box(0.4, 0.4),
            box(0.7, 0.8),
          ],
        );
      },
    );
  }
}

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  static const double size = 40;

  Widget box(double x, double y) {
    return Positioned(
      // Kita kalikan x dan y dengan size untuk menempatkan kotak di grid
      left: x * size,
      top: y * size,
      child: Container(
        width: size + 10,
        height: size,
        color: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        // Lebar 5 kotak, Tinggi 3 kotak
        width: size * 5, 
        height: size * 3,
        child: Stack(
          children: [
            // Baris 1 (Paling atas)
            box(0, 0), // Kiri atas
            box(4, 0), // Kanan atas

            // Baris 2 (Tengah)
            box(1, 1), // Kiri tengah
            box(3, 1), // Kanan tengah

            // Baris 3 (Paling bawah)
            box(2, 2), // Tengah bawah (ujung V)
          ],
        ),
      ),
    );
  }
}

class PageThree extends StatelessWidget {
  const PageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Kita hitung ukuran satu kotak berdasarkan lebar layar dibagi 8
        final double size = constraints.maxWidth / 8;

        return Center(
          child: SizedBox(
            width: size * 8,
            height: size * 8,
            child: Stack(
              children: [
                // Gunakan nested loop untuk membuat grid 8x8
                for (int row = 0; row < 8; row++)
                  for (int col = 0; col < 8; col++)
                    // Kotak hanya digambar jika (row + col) adalah genap
                    // Ini yang menciptakan pola selang-seling merah-putih
                    if ((row + col) % 2 != 0)
                      Positioned(
                        left: col * size,
                        top: row * size,
                        child: Container(
                          width: size,
                          height: size,
                          color: Colors.red,
                        ),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}