import 'package:flutter/material.dart';
import 'weather_screen.dart';
import 'crop_screen.dart';
import 'pest_screen.dart';
import 'profile_screen.dart';
import 'soil_screen.dart';

class DashboardScreen extends StatefulWidget {
  final bool isGuest;
  const DashboardScreen({Key? key, required this.isGuest}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const CropScreen(),
    const PestScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.green.shade900,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(0, Icons.home),
            _buildNavItem(1, Icons.compost),
            _buildNavItem(2, Icons.yard),
            _buildNavItem(3, Icons.person),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? Colors.white : Colors.white60, size: 28),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 5,
              height: 5,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            )
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/farm_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.black.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good Morning Farmer',
                    style: TextStyle(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white.withOpacity(0.5)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Weather Today', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: const [
                            Icon(Icons.cloud, color: Colors.blue, size: 30),
                            SizedBox(width: 10),
                            Text(
                              '28°C | Light Rain',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E3A5F)),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        Expanded(
          child: Container(
            color: const Color(0xFFF5F5DC),
            padding: const EdgeInsets.all(24),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _buildGridButton(context, 'Crop Advice', Icons.grass, Colors.green.shade600, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CropScreen()));
                }),
                _buildGridButton(context, 'Weather', Icons.cloud, Colors.blue.shade600, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const WeatherScreen()));
                }),
                _buildGridButton(context, 'Soil Health', Icons.history_edu, Colors.orange.shade800, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SoilScreen()));
                }),
                _buildGridButton(context, 'Pest Alert', Icons.pest_control, Colors.red.shade600, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PestScreen()));
                }),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildGridButton(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
