import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:url_launcher/url_launcher.dart';

class RecyclingTipsScreen extends StatefulWidget {
  const RecyclingTipsScreen({super.key});

  @override
  State<RecyclingTipsScreen> createState() => _RecyclingTipsScreenState();
}

class _RecyclingTipsScreenState extends State<RecyclingTipsScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;

  final List<Map<String, dynamic>> _tips = [
    {
      'title': 'Plastic Bottle to Flower Vase',
      'desc': 'Apni purani plastic bottles ko paint karein aur khoobsurat flower vase banayein.',
      'icon': LineIcons.leaf,
      'color': Colors.teal,
      'bgColor': const Color(0xFFE0F2F1),
      'videoUrl': 'https://www.youtube.com/results?search_query=plastic+bottle+flower+vase+craft',
    },
    {
      'title': 'Old Clothes to Tote Bags',
      'desc': 'Purani T-shirts ko kaat kar reusable grocery bags banayein.',
      'icon': LineIcons.tShirt,
      'color': Colors.blue,
      'bgColor': const Color(0xFFE3F2FD),
      'videoUrl': 'https://www.youtube.com/results?search_query=diy+tote+bag+from+old+tshirt',
    },
    {
      'title': 'Tin Cans to Desk Organizers',
      'desc': 'Khali tin cans ko wash kar ke un par wrapping paper lagayein aur pens rakhne ke liye istemal karein.',
      'icon': LineIcons.pen,
      'color': Colors.orange,
      'bgColor': const Color(0xFFFFF3E0),
      'videoUrl': 'https://www.youtube.com/results?search_query=tin+can+desk+organizer+diy',
    },
    {
      'title': 'Egg Cartons to Seed Starters',
      'desc': 'Andon ke khali cartons mein mitti daal kar naye poday ugane ke liye istemal karein.',
      'icon': LineIcons.seedling,
      'color': Colors.green,
      'bgColor': const Color(0xFFE8F5E9),
      'videoUrl': 'https://www.youtube.com/results?search_query=egg+carton+seed+starter',
    },
    {
      'title': 'Shoe Boxes to Storage Bins',
      'desc': 'Jooton ke khali dabbon ko apne drawers mein as a storage divider use karein.',
      'icon': LineIcons.box,
      'color': Colors.brown,
      'bgColor': const Color(0xFFEFEBE9),
      'videoUrl': 'https://www.youtube.com/results?search_query=shoe+box+storage+diy',
    },
  ];

  Future<void> _launchVideo(String url) async {
    final Uri uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open video')),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Creative DIY & Reuse', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'Swipe to discover creative ways to reuse waste!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: _tips.length,
              itemBuilder: (context, index) => _buildFlashcard(_tips[index], index),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _tips.length,
                  (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? const Color(0xFF1B5E20) : Colors.grey[400],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildFlashcard(Map<String, dynamic> tip, int index) {
    double scale = _currentPage == index ? 1.0 : 0.9;
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 300),
      tween: Tween<double>(begin: scale, end: scale),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            margin: const EdgeInsets.only(bottom: 20, right: 10, left: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 10))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: tip['bgColor'],
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: tip['color'].withOpacity(0.3), blurRadius: 15, spreadRadius: 5)],
                        ),
                        child: Icon(tip['icon'], size: 80, color: tip['color']),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: tip['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'TIP #${index + 1}',
                            style: TextStyle(color: tip['color'], fontWeight: FontWeight.bold, letterSpacing: 1.5),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          tip['title'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          tip['desc'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, color: Colors.black54, height: 1.5),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                            onPressed: () => _launchVideo(tip['videoUrl']),
                            icon: const Icon(LineIcons.youtube),
                            label: const Text('Watch Video', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        )
                      ],
                    ),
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