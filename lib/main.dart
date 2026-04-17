import 'package:flutter/material.dart';

void main() {
  runApp(const VolleyInsightApp());
}

class VolleyInsightApp extends StatelessWidget {
  const VolleyInsightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VolleyInsight',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F9),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF7A45)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

// --- 數據模型 ---
class Player {
  String id;
  String name;
  String number;
  String grade;
  String height;
  String weight;

  Player({
    required this.id,
    required this.name,
    required this.number,
    required this.grade,
    required this.height,
    required this.weight,
  });
}

// --- 登入畫面 ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF7A45),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.bolt, size: 50, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                'VolleyInsight',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                '攻防之眼 賽事分析',
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 48),
              TextField(
                decoration: InputDecoration(
                  hintText: '帳號 (user)',
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF2A2A3D),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '密碼 (pass)',
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF2A2A3D),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7A45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '登入系統',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 主畫面 ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RankingsScreen()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VolleyInsight', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          )
        ],
      ),
      body: _selectedIndex == 0 ? _buildHomeBody() : const Center(child: Text('個人頁面 (開發中)')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFFFF7A45),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '首頁'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: '排名'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: '我的'),
        ],
      ),
    );
  }

  Widget _buildHomeBody() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Row(
          children: [
            Expanded(
              child: _buildFeatureCard(context, '上傳比賽', Icons.cloud_upload, const Color(0xFF6B52FF), Colors.white, onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UploadMatchScreen()),
                );
              }),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildFeatureCard(context, '球員管理', Icons.people, Colors.white, Colors.black, onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PlayerManagementScreen()),
                );
              }),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildFeatureCard(context, '賽季排名 & 數據', Icons.emoji_events, Colors.white, Colors.black, isWide: true, onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RankingsScreen()),
          );
        }),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E2C),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('舉球員特訓', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('精準軌跡 analysis，提升穩定性。', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const UploadTrainingScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF7A45)),
                child: const Text('進入訓練', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('近期賽事', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('全部', style: TextStyle(color: Colors.blue)),
          ],
        ),
        const SizedBox(height: 12),
        _buildMatchItem('資管系 vs 電機系', '2025-05-20', '2-1', Colors.green),
        _buildMatchItem('資管系 vs 體育系', '2025-05-18', '0-2', Colors.red),
      ],
    );
  }

  Widget _buildFeatureCard(BuildContext context, String title, IconData icon, Color bgColor, Color textColor, {bool isWide = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 10, offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: textColor, size: 32),
            SizedBox(height: isWide ? 8 : 16),
            Text(title, style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchItem(String title, String date, String score, Color statusColor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MatchDetailScreen(title: title, date: date, score: score)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(width: 4, height: 40, color: statusColor),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ],
            ),
            Text(score, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          ],
        ),
      ),
    );
  }
}

// --- 上傳比賽畫面 ---
class UploadMatchScreen extends StatefulWidget {
  const UploadMatchScreen({super.key});

  @override
  State<UploadMatchScreen> createState() => _UploadMatchScreenState();
}

class _UploadMatchScreenState extends State<UploadMatchScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedOpponent;
  String? _videoFileName;

  final List<String> _departments = [
    '教育系', '輔諮', '幼教', '中文', '應歷', '外文', '企管', '應經', '資管', '行觀',
    '科管', '財金', '園藝', '森林', '獸醫', '應數', '資工', '土木', '生機', '電機', '生化'
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _simulateVideoPick() {
    setState(() {
      _videoFileName = "match_video_${DateTime.now().millisecondsSinceEpoch}.mp4";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已從相簿選取影片')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('上傳比賽', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('比賽日期', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            InkWell(
              onTap: () => _selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${_selectedDate.toLocal()}".split(' ')[0], style: const TextStyle(fontSize: 16)),
                    const Icon(Icons.calendar_today, color: Color(0xFFFF7A45)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('對手名稱 (系別)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedOpponent,
              hint: const Text('選擇系別'),
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              items: _departments.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedOpponent = newValue;
                });
              },
            ),
            const SizedBox(height: 24),
            const Text('比賽影片', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _simulateVideoPick,
              child: Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.video_library, size: 48, color: _videoFileName == null ? Colors.grey : const Color(0xFF6B52FF)),
                    const SizedBox(height: 12),
                    Text(_videoFileName ?? '點擊從相簿選取影片', style: TextStyle(color: _videoFileName == null ? Colors.grey : Colors.black)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedOpponent == null || _videoFileName == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('請填寫完整資訊並上傳影片')),
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VideoConfirmScreen(
                        date: "${_selectedDate.toLocal()}".split(' ')[0],
                        opponent: _selectedOpponent!,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('下一步：確認影片', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 上傳特訓影片畫面 ---
class UploadTrainingScreen extends StatefulWidget {
  const UploadTrainingScreen({super.key});

  @override
  State<UploadTrainingScreen> createState() => _UploadTrainingScreenState();
}

class _UploadTrainingScreenState extends State<UploadTrainingScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _videoFileName;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _simulateVideoPick() {
    setState(() {
      _videoFileName = "training_video_${DateTime.now().millisecondsSinceEpoch}.mp4";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已從相簿選取影片')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('上傳特訓影片', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('訓練日期', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            InkWell(
              onTap: () => _selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${_selectedDate.toLocal()}".split(' ')[0], style: const TextStyle(fontSize: 16)),
                    const Icon(Icons.calendar_today, color: Color(0xFFFF7A45)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('訓練影片', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _simulateVideoPick,
              child: Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.video_library, size: 48, color: _videoFileName == null ? Colors.grey : const Color(0xFF6B52FF)),
                    const SizedBox(height: 12),
                    Text(_videoFileName ?? '點擊從相簿選取影片', style: TextStyle(color: _videoFileName == null ? Colors.grey : Colors.black)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_videoFileName == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('請選取影片')),
                    );
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TrainingConfirmScreen(
                        date: "${_selectedDate.toLocal()}".split(' ')[0],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('下一步：確認影片', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 特訓影片確認畫面 ---
class TrainingConfirmScreen extends StatelessWidget {
  final String date;

  const TrainingConfirmScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('確認影片', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1574629810360-7efbbe195018?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80'),
                        fit: BoxFit.cover,
                        opacity: 0.6,
                      ),
                    ),
                    child: Stack(
                      children: [
                        const Center(
                          child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$date 個人特訓分析', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              const Text('00:05:12 • 1080p', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.insights, color: Color(0xFF6B52FF), size: 20),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('分析內容', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                              SizedBox(height: 4),
                              Text('系統將分析舉球出手角度、軌跡穩定性及球速。', style: TextStyle(color: Colors.black54, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UploadProgressScreen(matchTitle: '$date 特訓影片')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B52FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('確定上傳', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 影片確認畫面 ---
class VideoConfirmScreen extends StatelessWidget {
  final String date;
  final String opponent;

  const VideoConfirmScreen({super.key, required this.date, required this.opponent});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('確認影片', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 影片預覽區域
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1592656094267-764a45160876?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80'),
                        fit: BoxFit.cover,
                        opacity: 0.6,
                      ),
                    ),
                    child: Stack(
                      children: [
                        const Center(
                          child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$date vs $opponent', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              const Text('00:45:20 • 1080p', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // 上傳須知
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.shade200),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline, color: Colors.amber.shade800, size: 20),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('上傳須知', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                              SizedBox(height: 4),
                              Text('影片分析約需 10-15 分鐘，完成後將自動發送通知。', style: TextStyle(color: Colors.black54, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UploadProgressScreen(matchTitle: '$date vs $opponent')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B52FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('確定上傳', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 上傳成功/進度畫面 ---
class UploadProgressScreen extends StatefulWidget {
  final String matchTitle;
  const UploadProgressScreen({super.key, required this.matchTitle});

  @override
  State<UploadProgressScreen> createState() => _UploadProgressScreenState();
}

class _UploadProgressScreenState extends State<UploadProgressScreen> {
  double _progress = 0.3; // 模擬進度

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => _progress = 0.6);
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _progress = 0.8);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, size: 48, color: Colors.green),
              ),
              const SizedBox(height: 24),
              const Text('上傳成功！', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text(
                '系統正在分析您的影片\n您可以先回到主畫面，稍後再查看結果。',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, height: 1.5),
              ),
              const SizedBox(height: 48),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.videocam, color: Colors.grey),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.matchTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _progress,
                              backgroundColor: Colors.grey.shade200,
                              color: const Color(0xFFFF7A45),
                              minHeight: 6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text('分析處理中...', style: TextStyle(color: Colors.orange.shade800, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 64),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E1E2C),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('回到主畫面', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 賽季排名畫面 ---
class RankingsScreen extends StatefulWidget {
  const RankingsScreen({super.key});

  @override
  State<RankingsScreen> createState() => _RankingsScreenState();
}

class _RankingsScreenState extends State<RankingsScreen> {
  int _tabIndex = 0; // 0: 球隊積分榜, 1: 個人排行榜

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E2C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const Icon(Icons.emoji_events, color: Color(0xFFFF7A45)),
            const SizedBox(width: 8),
            const Text('聯盟賽季排名', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Column(
        children: [
          // 自定義 Tab 切換
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A3D),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  _buildTabItem(0, '球隊積分榜'),
                  _buildTabItem(1, '個人排行榜'),
                ],
              ),
            ),
          ),
          // 內容區域
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: _tabIndex == 0 ? const TeamRankingList() : const PlayerRankingList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    bool isSelected = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tabIndex = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFF7A45) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white60,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

// --- 球隊積分榜列表 ---
class TeamRankingList extends StatelessWidget {
  const TeamRankingList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> teams = [
      {'rank': 1, 'name': '體育學系', 'w': 12, 'l': 0, 'rate': '100%', 'pts': 36, 'color': Colors.amber},
      {'rank': 2, 'name': '資訊管理', 'w': 10, 'l': 2, 'rate': '83.3%', 'pts': 30, 'color': Colors.blue},
      {'rank': 3, 'name': '電機工程', 'w': 8, 'l': 3, 'rate': '72.7%', 'pts': 24, 'color': Colors.indigo},
      {'rank': 4, 'name': '土木工程', 'w': 6, 'l': 6, 'rate': '50.0%', 'pts': 18, 'color': Colors.blueAccent},
      {'rank': 5, 'name': '應用歷史', 'w': 4, 'l': 8, 'rate': '33.3%', 'pts': 12, 'color': Colors.deepPurple},
      {'rank': 6, 'name': '生物機電', 'w': 3, 'l': 8, 'rate': '27.2%', 'pts': 9, 'color': Colors.blueGrey},
      {'rank': 7, 'name': '外國語言', 'w': 1, 'l': 11, 'rate': '8.3%', 'pts': 3, 'color': Colors.indigoAccent},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 表頭
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            children: [
              SizedBox(width: 30, child: Text('#', style: TextStyle(color: Colors.grey))),
              Expanded(child: Text('球隊', style: TextStyle(color: Colors.grey))),
              SizedBox(width: 30, child: Text('勝', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
              SizedBox(width: 30, child: Text('負', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
              SizedBox(width: 60, child: Text('勝率', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
              SizedBox(width: 40, child: Text('積分', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFFF7A45), fontWeight: FontWeight.bold))),
            ],
          ),
        ),
        const Divider(),
        ...teams.map((t) => _buildTeamRow(t)),
        const SizedBox(height: 16),
        const Center(
          child: Text('* 點擊球隊查看球員名單與賽程', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ),
      ],
    );
  }

  Widget _buildTeamRow(Map<String, dynamic> t) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text('${t['rank']}', style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: t['color'],
                  child: Text(t['name'][0], style: const TextStyle(color: Colors.white, fontSize: 10)),
                ),
                const SizedBox(width: 8),
                Text(t['name'], style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          SizedBox(width: 30, child: Text('${t['w']}', textAlign: TextAlign.center)),
          SizedBox(width: 30, child: Text('${t['l']}', textAlign: TextAlign.center)),
          SizedBox(width: 60, child: Text(t['rate'], textAlign: TextAlign.center)),
          SizedBox(width: 40, child: Text('${t['pts']}', style: const TextStyle(color: Color(0xFFFF7A45), fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}

// --- 個人排行榜列表 ---
class PlayerRankingList extends StatelessWidget {
  const PlayerRankingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 類型切換 (得分王, 攔網王...)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTypeChip('得分王', true),
              const SizedBox(width: 8),
              _buildTypeChip('攔網王', false),
              const SizedBox(width: 8),
              _buildTypeChip('最佳舉球', false),
            ],
          ),
        ),
        // 前三名頒獎台
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _PodiumItem(rank: 2, name: '陳建豪', score: '2'),
              SizedBox(width: 16),
              _PodiumItem(rank: 1, name: '林靖翔', score: '1', isMain: true),
              SizedBox(width: 16),
              _PodiumItem(rank: 3, name: '張偉德', score: '3'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // 列表
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ListView(
              children: [
                _buildPlayerItem(1, '林靖翔', '資訊管理', 185),
                _buildPlayerItem(2, '陳建豪', '體育學系', 178),
                _buildPlayerItem(3, '張偉德', '電機工程', 156),
                _buildPlayerItem(4, '李易宸', '資訊管理', 142),
                _buildPlayerItem(5, '黃志明', '土木工程', 130),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTypeChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF6B52FF) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPlayerItem(int rank, String name, String dept, int score) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text('$rank', style: const TextStyle(color: Colors.grey))),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(dept, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text('$score', style: const TextStyle(color: Color(0xFF6B52FF), fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }
}

class _PodiumItem extends StatelessWidget {
  final int rank;
  final String name;
  final String score;
  final bool isMain;

  const _PodiumItem({
    required this.rank,
    required this.name,
    required this.score,
    this.isMain = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CircleAvatar(
              radius: isMain ? 35 : 28,
              backgroundColor: isMain ? const Color(0xFFFFD700).withAlpha(76) : Colors.grey.shade200,
              child: Icon(Icons.person, size: isMain ? 40 : 30, color: Colors.grey),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isMain ? const Color(0xFFFFD700) : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('$rank', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          width: isMain ? 60 : 50,
          height: isMain ? 80 : 60,
          decoration: BoxDecoration(
            color: isMain ? const Color(0xFFFFD700).withAlpha(178) : Colors.grey.shade200,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          alignment: Alignment.center,
          child: Text(score, style: TextStyle(color: isMain ? Colors.white : Colors.grey, fontSize: 20, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

// --- 設定畫面 ---
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('設定'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          _buildSettingsItem(
            context,
            icon: Icons.people_outline,
            title: '球員管理',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PlayerManagementScreen()),
              );
            },
          ),
          _buildSettingsItem(
            context,
            icon: Icons.lock_outline,
            title: '修改密碼',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
              );
            },
          ),
          _buildSettingsItem(
            context,
            icon: Icons.notifications_none,
            title: '通知設定',
            onTap: () {},
          ),
          _buildSettingsItem(
            context,
            icon: Icons.help_outline,
            title: '幫助與回饋',
            onTap: () {},
          ),
          _buildSettingsItem(
            context,
            icon: Icons.info_outline,
            title: '關於我們',
            onTap: () {},
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: OutlinedButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('登出帳號'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFFF7A45)),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

// --- 修改密碼畫面 ---
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('修改密碼'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPasswordField('目前密碼', _oldPasswordController),
            const SizedBox(height: 16),
            _buildPasswordField('新密碼', _newPasswordController),
            const SizedBox(height: 16),
            _buildPasswordField('確認新密碼', _confirmPasswordController),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('密碼修改成功！')),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  '儲存變更',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}

// --- 球員管理畫面 ---
class PlayerManagementScreen extends StatefulWidget {
  const PlayerManagementScreen({super.key});

  @override
  State<PlayerManagementScreen> createState() => _PlayerManagementScreenState();
}

class _PlayerManagementScreenState extends State<PlayerManagementScreen> {
  final List<Player> _players = [
    Player(id: '1', name: '王小明', number: '10', grade: '大三', height: '185', weight: '75'),
    Player(id: '2', name: '李大華', number: '07', grade: '大二', height: '178', weight: '70'),
  ];

  void _addOrEditPlayer({Player? player}) async {
    final result = await Navigator.push<Player>(
      context,
      MaterialPageRoute(
        builder: (context) => PlayerEditScreen(player: player),
      ),
    );

    if (result != null) {
      setState(() {
        if (player == null) {
          _players.add(result);
        } else {
          int index = _players.indexWhere((p) => p.id == player.id);
          _players[index] = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('球員管理'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: _players.length,
        itemBuilder: (context, index) {
          final p = _players[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFFF7A45),
                child: Text(p.number, style: const TextStyle(color: Colors.white)),
              ),
              title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${p.grade} | ${p.height}cm / ${p.weight}kg'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _addOrEditPlayer(player: p),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _players.removeAt(index);
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF7A45),
        onPressed: () => _addOrEditPlayer(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// --- 球員編輯/新增畫面 ---
class PlayerEditScreen extends StatefulWidget {
  final Player? player;
  const PlayerEditScreen({super.key, this.player});

  @override
  State<PlayerEditScreen> createState() => _PlayerEditScreenState();
}

class _PlayerEditScreenState extends State<PlayerEditScreen> {
  late TextEditingController _nameController;
  late TextEditingController _numberController;
  late TextEditingController _gradeController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.player?.name ?? '');
    _numberController = TextEditingController(text: widget.player?.number ?? '');
    _gradeController = TextEditingController(text: widget.player?.grade ?? '');
    _heightController = TextEditingController(text: widget.player?.height ?? '');
    _weightController = TextEditingController(text: widget.player?.weight ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.player == null ? '新增球員' : '編輯球員'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField('姓名', _nameController),
            const SizedBox(height: 12),
            _buildTextField('背號', _numberController, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            _buildTextField('年級', _gradeController),
            const SizedBox(height: 12),
            _buildTextField('身高 (cm)', _heightController, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            _buildTextField('體重 (kg)', _weightController, keyboardType: TextInputType.number),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final newPlayer = Player(
                    id: widget.player?.id ?? DateTime.now().toString(),
                    name: _nameController.text,
                    number: _numberController.text,
                    grade: _gradeController.text,
                    height: _heightController.text,
                    weight: _weightController.text,
                  );
                  Navigator.pop(context, newPlayer);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A45),
                ),
                child: const Text('儲存', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _gradeController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }
}

// --- 賽事詳情畫面 ---
class MatchDetailScreen extends StatelessWidget {
  final String title;
  final String date;
  final String score;

  const MatchDetailScreen({super.key, required this.title, required this.date, required this.score});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('$date • $score', style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: '進攻分析'),
              Tab(text: '防守站位'),
              Tab(text: '球員數據'),
            ],
            indicatorColor: Color(0xFFFF7A45),
            labelColor: Color(0xFFFF7A45),
            unselectedLabelColor: Colors.grey,
          ),
        ),
        body: const TabBarView(
          children: [
            AttackAnalysisTab(),
            DefensePositionTab(),
            PlayerDataTab(),
          ],
        ),
      ),
    );
  }
}

// --- 進攻分析分頁 ---
class AttackAnalysisTab extends StatefulWidget {
  const AttackAnalysisTab({super.key});

  @override
  State<AttackAnalysisTab> createState() => _AttackAnalysisTabState();
}

class _AttackAnalysisTabState extends State<AttackAnalysisTab> {
  int _viewIndex = 0; // 0: 路線 & 成功率, 1: 落點熱區

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              _buildSwitchButton(0, '⚡ 路線 & 成功率'),
              const SizedBox(width: 8),
              _buildSwitchButton(1, '🎯 落點熱區'),
              const Spacer(),
              _buildSetFilter(),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_viewIndex == 0 ? '⚡ 本隊進攻路線圖' : '🎯 落點熱區分析 (對方半場)', 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 0.8,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDEBD0), // 球場顏色
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.brown, width: 2),
                          ),
                          child: CustomPaint(
                            painter: CourtPainter(isAttack: _viewIndex == 0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_viewIndex == 0) _buildAttackStats(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchButton(int index, String label) {
    bool isSelected = _viewIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _viewIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF7A45) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSetFilter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
      child: const Row(
        children: [
          Text('局: 全 1 2', style: TextStyle(fontSize: 10, color: Colors.grey)),
          Icon(Icons.arrow_drop_down, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildAttackStats() {
    return const Padding(
      padding: EdgeInsets.only(top: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatBox(label: 'P4 (大砲)', count: '13 次', rate: '46%', color: Colors.blue),
          _StatBox(label: 'P3 (快攻)', count: '16 次', rate: '69%', color: Colors.green),
          _StatBox(label: 'P2 (副攻)', count: '6 次', rate: '50%', color: Colors.orange),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String count;
  final String rate;
  final Color color;
  const _StatBox({required this.label, required this.count, required this.rate, required this.color});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        Text(count, style: const TextStyle(fontSize: 12)),
        Text(rate, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// --- 防守站位分頁 ---
class DefensePositionTab extends StatefulWidget {
  const DefensePositionTab({super.key});

  @override
  State<DefensePositionTab> createState() => _DefensePositionTabState();
}

class _DefensePositionTabState extends State<DefensePositionTab> {
  int _selectedSet = 1;
  int? _selectedRound;

  @override
  Widget build(BuildContext context) {
    if (_selectedRound != null) {
      return _buildRoundDetail();
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              _buildSetChip(1),
              const SizedBox(width: 8),
              _buildSetChip(2),
              const SizedBox(width: 8),
              _buildSetChip(3),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade100)),
                child: ListTile(
                  leading: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: index % 3 == 0 ? Colors.green.shade50 : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(index % 3 == 0 ? '勝' : '負', style: TextStyle(color: index % 3 == 0 ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
                  ),
                  title: Text('SCORE  ${index} : ${index + 1}'),
                  subtitle: Text(index % 3 == 0 ? '對方 P2 吊球至三米線 (防守成功)' : '對方 P4 強攻大斜線 (得分)'),
                  trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                  onTap: () => setState(() => _selectedRound = index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSetChip(int set) {
    bool isSelected = _selectedSet == set;
    return GestureDetector(
      onTap: () => setState(() => _selectedSet = set),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF7A45) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text('第 $set 局', style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildRoundDetail() {
    return Column(
      children: [
        Container(
          color: const Color(0xFF1E1E2C),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16), onPressed: () => setState(() => _selectedRound = null)),
              const Text('返回列表', style: TextStyle(color: Colors.white, fontSize: 12)),
              const Expanded(child: Center(child: Text('4 : 5', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4)), child: const Text('防守得分', style: TextStyle(color: Colors.white, fontSize: 10))),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 0.8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDEBD0),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.brown, width: 2),
                    ),
                    child: CustomPaint(painter: DefensePainter()),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('戰術分析', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 8),
                      Text('對方發球 (防守成功)。', style: TextStyle(fontSize: 14)),
                      SizedBox(height: 4),
                      Text('建議：觀察到對手 Serve 比例較高，後排防守應注意位移。', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// --- 球員數據分頁 ---
class PlayerDataTab extends StatelessWidget {
  const PlayerDataTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('📊 隊伍綜合能力', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          Center(
            child: SizedBox(
              width: 200, height: 200,
              child: CustomPaint(painter: RadarChartPainter()),
            ),
          ),
          const SizedBox(height: 32),
          const Text('詳細數據紀錄', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 20,
              headingRowColor: WidgetStateProperty.all(Colors.grey.shade50),
              columns: const [
                DataColumn(label: Text('球員')),
                DataColumn(label: Text('發球 Serve')),
                DataColumn(label: Text('攻擊 Attack')),
                DataColumn(label: Text('吊球 Tip')),
                DataColumn(label: Text('攔網 Block')),
              ],
              rows: [
                _buildDataRow('7', '林靖翔', '18  3  2', '35  18  4', '8  4  1', '12  3'),
                _buildDataRow('10', '陳建豪', '15  1  3', '42  20  6', '5  2  0', '5  1'),
                _buildDataRow('18', '許庭維', '12  0  1', '15  8  1', '2  1  0', '25  8'),
                _buildDataRow('5', '洪煜程', '20  2  2', '3  1  0', '6  3  0', '8  1'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildDataRow(String num, String name, String serve, String attack, String tip, String block) {
    return DataRow(cells: [
      DataCell(Row(children: [
        CircleAvatar(radius: 10, backgroundColor: Colors.black, child: Text(num, style: const TextStyle(color: Colors.white, fontSize: 10))),
        const SizedBox(width: 8),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      ])),
      DataCell(Text(serve)),
      DataCell(Text(attack)),
      DataCell(Text(tip)),
      DataCell(Text(block)),
    ]);
  }
}

// --- 球場繪製 ---
class CourtPainter extends CustomPainter {
  final bool isAttack;
  CourtPainter({required this.isAttack});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2;
    // 球場線
    canvas.drawLine(Offset(0, size.height * 0.3), Offset(size.width, size.height * 0.3), paint..strokeWidth = 1..color = Colors.white.withAlpha(150)); // 三米線
    
    if (isAttack) {
      // 繪製攻擊路線箭頭 (模擬)
      _drawArrow(canvas, Offset(size.width * 0.5, size.height * 0.9), Offset(size.width * 0.2, size.height * 0.2), Colors.blue);
      _drawArrow(canvas, Offset(size.width * 0.5, size.height * 0.9), Offset(size.width * 0.5, size.height * 0.1), Colors.black);
      _drawArrow(canvas, Offset(size.width * 0.5, size.height * 0.9), Offset(size.width * 0.8, size.height * 0.2), Colors.orange);
    } else {
      // 繪製落點熱區 (模擬)
      final dotPaint = Paint()..color = Colors.red.withAlpha(120)..style = PaintingStyle.fill;
      final randomPoints = [
        Offset(size.width * 0.3, size.height * 0.2), Offset(size.width * 0.4, size.height * 0.3),
        Offset(size.width * 0.7, size.height * 0.15), Offset(size.width * 0.5, size.height * 0.4),
        Offset(size.width * 0.2, size.height * 0.5), Offset(size.width * 0.8, size.height * 0.6),
      ];
      for (var p in randomPoints) {
        canvas.drawCircle(p, 8, dotPaint);
      }
    }
  }

  void _drawArrow(Canvas canvas, Offset start, Offset end, Color color) {
    final paint = Paint()..color = color..strokeWidth = 3..style = PaintingStyle.stroke;
    canvas.drawLine(start, end, paint);
    // 箭頭頭部
    final path = Path();
    path.moveTo(end.dx, end.dy);
    path.lineTo(end.dx - 5, end.dy + 10);
    path.lineTo(end.dx + 5, end.dy + 10);
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DefensePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2;
    canvas.drawLine(Offset(0, size.height * 0.3), Offset(size.width, size.height * 0.3), paint..color = Colors.white.withAlpha(100));

    // 繪製球員站位 (模擬)
    _drawPlayer(canvas, Offset(size.width * 0.2, size.height * 0.4), '4', Colors.blue);
    _drawPlayer(canvas, Offset(size.width * 0.5, size.height * 0.5), '3', Colors.blue);
    _drawPlayer(canvas, Offset(size.width * 0.8, size.height * 0.4), '2', Colors.blue);
    _drawPlayer(canvas, Offset(size.width * 0.2, size.height * 0.7), '5', Colors.blue);
    _drawPlayer(canvas, Offset(size.width * 0.8, size.height * 0.7), '1', Colors.blue);
    _drawPlayer(canvas, Offset(size.width * 0.5, size.height * 0.8), 'L', Colors.orange);

    // 繪製攻擊路線 (虛線)
    final dashPaint = Paint()..color = Colors.red..strokeWidth = 2..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(size.width * 0.8, size.height * 0.1), Offset(size.width * 0.1, size.height * 0.9), dashPaint);
  }

  void _drawPlayer(Canvas canvas, Offset center, String label, Color color) {
    canvas.drawCircle(center, 12, Paint()..color = color);
    final textPainter = TextPainter(
      text: TextSpan(text: label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, center - Offset(textPainter.width / 2, textPainter.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class RadarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint()..color = Colors.grey.shade300..style = PaintingStyle.stroke;

    // 繪製六邊形網格
    for (var i = 1; i <= 3; i++) {
      canvas.drawPath(_getPolygonPath(center, radius * (i / 3), 6), paint);
    }

    // 繪製數據區域
    final dataPaint = Paint()..color = const Color(0xFFFF7A45).withAlpha(150)..style = PaintingStyle.fill;
    
    // 實際上應正確計算 x,y，這裡用一個固定的模擬形狀
    canvas.drawPath(_getPolygonPath(center, radius * 0.7, 6), dataPaint);
  }

  Path _getPolygonPath(Offset center, double radius, int sides) {
    final path = Path();
    for (var i = 0; i < sides; i++) {
      final px = center.dx + radius * (i == 0 ? 1 : (i == 3 ? -1 : (i == 1 || i == 5 ? 0.5 : -0.5)));
      final py = center.dy + radius * (i == 0 ? 0 : (i == 3 ? 0 : (i < 3 ? 0.866 : -0.866)));
      if (i == 0) {
        path.moveTo(px, py);
      } else {
        path.lineTo(px, py);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
