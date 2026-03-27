import 'package:flutter/material.dart';
import 'login_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({Key? key}) : super(key: key);

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/farm_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.white.withOpacity(0.7),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.green),
                        onPressed: () {},
                      ),
                      const Text(
                        'Choose Your Language',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                _buildLanguageButton(
                  context,
                  'தமிழ்',
                  [Colors.blue.shade400, Colors.blue.shade700],
                ),
                _buildLanguageButton(
                  context,
                  'हिन्दी',
                  [Colors.orange.shade400, Colors.orange.shade800],
                ),
                _buildLanguageButton(
                  context,
                  'English',
                  [Colors.white, Colors.white],
                ),
                const Spacer(),
                Container(
                  height: 60,
                  width: double.infinity,
                  color: const Color(0xFF1B5E20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Icon(Icons.home, color: Colors.white),
                      Icon(Icons.compost, color: Colors.white70),
                      Icon(Icons.yard, color: Colors.white70),
                      Icon(Icons.person, color: Colors.white70),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageButton(BuildContext context, String title, List<Color> colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 12.0),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
        },
        child: Container(
          width: double.infinity,
          height: 65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(colors: colors),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2)),
            ],
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: title == 'English' ? Colors.red.shade900 : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
