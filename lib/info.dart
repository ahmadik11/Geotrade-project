// info.dart
import 'package:flutter/material.dart';

class InfoPage extends StatefulWidget {
  final String section;

  const InfoPage({super.key, required this.section});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  static const Color kGold = Color(0xFFD4AF37);

  late String selectedSection;
  int questionIndex = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Which mineral is known as a precious metal?',
      'options': ['Gold', 'Limestone', 'Coal', 'Salt'],
      'answer': 'Gold',
    },
    {
      'question': 'Which of these is a Non-Metallic mineral?',
      'options': ['Iron', 'Diamond', 'Copper', 'Zinc'],
      'answer': 'Diamond',
    },
    {
      'question': 'Where can you find Gold in Nigeria?',
      'options': ['Osun State', 'Lagos State', 'Rivers State', 'Benue State'],
      'answer': 'Osun State',
    },
    {
      'question': 'Which Nigerian state is famous for large deposits of Tin?',
      'options': ['Plateau State', 'Kano State', 'Enugu State', 'Oyo State'],
      'answer': 'Plateau State',
    },
    {
      'question': 'Which mineral is mainly used in cement production?',
      'options': ['Coal', 'Gypsum', 'Limestone', 'Salt'],
      'answer': 'Limestone',
    },
    {
      'question': 'Nigeria is the leading African producer of which mineral?',
      'options': ['Oil & Gas', 'Gold', 'Coal', 'Iron Ore'],
      'answer': 'Oil & Gas',
    },
    {
      'question': 'Which mineral is found in Enugu and used for energy?',
      'options': ['Coal', 'Zinc', 'Salt', 'Lead'],
      'answer': 'Coal',
    },
  ];

  @override
  void initState() {
    super.initState();
    selectedSection = widget.section;
  }

  void checkAnswer(String selected) {
    final correct = questions[questionIndex]['answer'] as String;
    if (selected == correct) {
      score++;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('✅ Correct!'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('❌ Wrong!'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }

    setState(() {
      if (questionIndex < questions.length - 1) {
        questionIndex++;
      } else {
        showDialog(
          context: context,
          builder:
              (_) => AlertDialog(
                backgroundColor: Colors.grey[900],
                title: const Text(
                  '🎉 Quiz Completed!',
                  style: TextStyle(color: kGold, fontWeight: FontWeight.bold),
                ),
                content: Text(
                  'Your Score: $score/${questions.length}',
                  style: const TextStyle(fontSize: 18),
                ),
                actions: [
                  TextButton(
                    child: const Text(
                      'Restart',
                      style: TextStyle(color: kGold),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() {
                        questionIndex = 0;
                        score = 0;
                      });
                    },
                  ),
                  TextButton(
                    child: const Text('Close', style: TextStyle(color: kGold)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
        );
      }
    });
  }

  Widget getSelectedSectionWidget() {
    switch (selectedSection) {
      case 'About Us':
        return buildAboutSection();
      case 'Contact Us':
        return buildContactSection();
      case 'Quiz':
        return buildQuizSection();
      default:
        return const SizedBox.shrink();
    }
  }

  /// -------------------- ABOUT US --------------------
  Widget buildAboutSection() {
    return _infoCard(
      title: 'About Us',
      content:
          'African Resources is an educational platform dedicated to showcasing Nigeria’s rich and diverse mineral resources. '
          'Our mission is to enlighten students, researchers, and traders about the different types of minerals, their uses, and where they can be found.\n\n'
          '🌍 Mission: To provide easy access to reliable information about Nigerian minerals and encourage sustainable exploration.\n\n'
          '🚀 Vision: To become the leading digital hub for knowledge and awareness about Nigeria’s natural wealth.\n\n'
          '📚 What We Offer:\n'
          '• Detailed information about minerals\n'
          '• Interactive quizzes to test knowledge\n'
          '• Easy navigation through resources\n\n'
          'Whether you are a student, researcher, or enthusiast, African Resources is your go-to guide for learning about Nigeria’s mineral treasures.',
      icon: Icons.info_outline,
    );
  }

  /// -------------------- CONTACT US --------------------
  Widget buildContactSection() {
    return _infoCard(
      title: 'Contact Us',
      content:
          'We’d love to hear from you! Feel free to reach out:\n\n'
          '📧 Email: africanresources@gmail.com\n'
          '📞 Phone: +234 800 123 4567\n'
          '📍 Address: 123 Nigerian Resources HQ, Abuja, Nigeria\n\n'
          'Follow us on social media for updates:\n'
          '🔗 Facebook | Twitter | Instagram',
      icon: Icons.contact_mail,
    );
  }

  /// -------------------- QUIZ --------------------
  Widget buildQuizSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quiz Time! 🧠',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: kGold,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          questions[questionIndex]['question'] as String,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        ...((questions[questionIndex]['options'] as List).map<Widget>((option) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
                backgroundColor: kGold,
                foregroundColor: Colors.black,
                textStyle: const TextStyle(fontSize: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () => checkAnswer(option),
              child: Text(option as String),
            ),
          );
        }).toList()),
      ],
    );
  }

  /// -------------------- REUSABLE CARD --------------------
  Widget _infoCard({
    required String title,
    required String content,
    required IconData icon,
  }) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kGold.withOpacity(0.15), dark ? Colors.black : Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: dark ? Colors.black54 : Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(3, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 42, color: kGold),
              const SizedBox(width: 14),
              Text(
                title,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: dark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            content,
            style: TextStyle(
              fontSize: 17,
              color: dark ? Colors.white70 : Colors.black87,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  /// -------------------- MAIN BUILD --------------------
  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient:
              dark
                  ? const LinearGradient(
                    colors: [Colors.black, Color(0xFF111111)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                  : const LinearGradient(
                    colors: [Colors.white, Color(0xFFF9F9F9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: const Text(
                  'Nigerian Resources Hub',
                  style: TextStyle(color: kGold, fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                iconTheme: const IconThemeData(color: kGold),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: getSelectedSectionWidget(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
