import 'package:flutter/material.dart';

class Music extends StatefulWidget {
  const Music({super.key});

  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  static const primary = Color(0xFF117AAC);
  final _songCtrl = TextEditingController();

  // โมเดลง่าย ๆ
  SongRequest? nowPlaying = SongRequest(
    title: 'luther',
    artist: 'kendrick & SZA',
    table: 'A02',
  );

  final List<SongRequest> queue = [
    SongRequest(title: 'saturn', artist: 'SZA', table: 'A02'),
    SongRequest(title: 'reminder', artist: 'the weeknd', table: 'A01'),
  ];

  // โต๊ะปัจจุบัน (เอาไปผูกกับโต๊ะจริงภายหลังได้)
  final String currentTable = 'A01';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          "ຂໍເພງ",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 87, 168, 206),
                Color.fromARGB(255, 17, 122, 172),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'ຂໍເພງ',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: const Text(
                          'ໂຕະ A01',
                          style: TextStyle(
                            color: Color(0xFF117AAC),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          // 🔹 กล่องแรก: ຂໍເພງ
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // หัวข้อ
                Text('ປ້ອນຊື່ເພງ'),
                SizedBox(height: 8,),

                // ช่องกรอกเพลง
                TextField(
                  controller: _songCtrl,
                  onSubmitted: (_) => _addSong(),
                  decoration: InputDecoration(
                    hintText: 'Low - SZA',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // ปุ่มขอเพลง
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: FilledButton(
                    onPressed: _addSong,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF03A9F4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'ຂໍເພງ',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 🔹 กล่องที่สอง: ຄິວເພງ
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // หัวข้อ
                Row(
                  children: const [
                    Icon(Icons.music_note, size: 18, color: Color(0xFF117AAC)),
                    SizedBox(width: 6),
                    Text(
                      'ຄິວເພງ',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // เพลงຮ້ອງຢູ່
                if (nowPlaying != null) _nowPlayingTile(nowPlaying!),
                if (nowPlaying == null)
                  const Text(
                    'ຍັງບໍ່ມີເພງກຳລັງສຽງ',
                    style: TextStyle(color: Colors.black45),
                  ),

                const SizedBox(height: 16),

                // รายการລໍຖ້າ
                Text(
                  'ເພງຕໍ່ໄປ (${queue.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),

                for (int i = 0; i < queue.length; i++) ...[
                  _queueTile(queue[i], i + 1),
                  if (i != queue.length - 1)
                    const Divider(height: 18, color: Color(0xFFE9EDF2)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- widgets ----------
  Widget _nowPlayingTile(SongRequest s) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9), // เขียวอ่อน
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBFE7C3)), // เส้นขอบจาง
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // วงกลมไอคอนเล่น
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF2E7D32),
            ),
            child: const Icon(
              Icons.play_arrow_rounded,
              size: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                    children: [
                      TextSpan(
                        text: s.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      if (s.artist.isNotEmpty) const TextSpan(text: '  -  '),
                      if (s.artist.isNotEmpty)
                        const TextSpan(text: ' '), // spacing เล็กน้อย
                      if (s.artist.isNotEmpty)
                        TextSpan(
                          text: s.artist,
                          style: const TextStyle(color: Colors.black54),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'ຈາກໂຕະ: ${s.table}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _queueTile(SongRequest s, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                    children: [
                      TextSpan(
                        text: s.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      if (s.artist.isNotEmpty) const TextSpan(text: '  -  '),
                      if (s.artist.isNotEmpty)
                        TextSpan(
                          text: s.artist,
                          style: const TextStyle(color: Colors.black54),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'ຈາກໂຕະ: ${s.table}',
                  style: const TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _positionBadge(index),
        ],
      ),
    );
  }

  void _addSong() {
  final raw = _songCtrl.text.trim();
  if (raw.isEmpty) return;

  // แยก "title - artist" ถ้ามีเครื่องหมาย '-'
  String title = raw, artist = '';
  final idx = raw.indexOf('-');
  if (idx != -1) {
    title  = raw.substring(0, idx).trim();
    artist = raw.substring(idx + 1).trim();
  }

  // กันรายการซ้ำแบบง่าย: title+artist+table
  final key = '$title|$artist|$currentTable';
  final exists = queue.any((s) => '${s.title}|${s.artist}|${s.table}' == key);
  if (exists) {
    // ถ้าอยาก “ดันไปท้ายคิว” ใช้ 2 บรรทัดล่างแทน:
    // setState(() { queue.removeWhere((s) => '${s.title}|${s.artist}|${s.table}' == key); queue.add(SongRequest(title: title, artist: artist, table: currentTable)); });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ມີເພງນີ້ຢູ່ໃນຄິວແລ້ວ'), behavior: SnackBarBehavior.floating, duration: Duration(seconds: 1)),
    );
    return;
  }

  setState(() {
    queue.add(SongRequest(title: title, artist: artist, table: currentTable));
  });

  _songCtrl.clear();
  FocusScope.of(context).unfocus();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('ເພີ່ມ "$title" ແລ້ວ'),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 1),
    ),
  );
}


  Widget _positionBadge(int n) {
  return Container(
    width: 30,
    height: 30,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFE3F2FD),           // พื้นอ่อน
      shape: BoxShape.circle,
      border: Border.all(color: primary, width: 1.5),
    ),
    child: Text(
      '#$n',
      style: const TextStyle(
        color: primary,
        fontWeight: FontWeight.w800,
        fontSize: 12,
      ),
    ),
  );
}


  @override
  void dispose() {
    _songCtrl.dispose();
    super.dispose();
  }
}

class SongRequest {
  final String title;
  final String artist;
  final String table;
  SongRequest({required this.title, required this.artist, required this.table});
}
