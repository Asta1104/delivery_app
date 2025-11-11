import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QRScanPage extends StatelessWidget {
  const QRScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF117AAC);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 43, 43, 43),
      appBar: AppBar(
        title: const Text(
          'ສະແກນ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
        ),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF57A8CE), primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            const Text(
              'ສະແກນ QR Code ກັບພະນັກງານເພື່ອຮັບອໍເດີ້',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 24),
        
            // กรอบ QR จำลอง
            Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(240, 240),
                  painter: CornerFramePainter(),
                ),
                // QR Code
                QrImageView(
                  data: 'https://www.youtube.com/@Pazivalx',
                  size: 200,
                  backgroundColor: Colors.white,
                ),
              ],
            ),
            Spacer(),
        
            const SizedBox(height: 60),
            // ✅ ปุ่มกล้อง (อยู่ล่าง)
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.white54, width: 2),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Icons.image_outlined,
                color: Colors.white,
                size: 28,
              ),
            ),
            SizedBox(height: 70,)
          ],
        ),
      ),
    );
  }
}

// ---------- วาดกรอบมุม ----------
class CornerFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    const corner = 60.0;

    // 4 มุมของกรอบ
    final path = Path()
      ..moveTo(0, corner)
      ..lineTo(0, 0)
      ..lineTo(corner, 0)
      ..moveTo(size.width - corner, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, corner)
      ..moveTo(size.width, size.height - corner)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width - corner, size.height)
      ..moveTo(corner, size.height)
      ..lineTo(0, size.height)
      ..lineTo(0, size.height - corner);

    canvas.drawPath(path, paint);
  }
   @override
  bool shouldRepaint(CornerFramePainter oldDelegate) => false;
}
