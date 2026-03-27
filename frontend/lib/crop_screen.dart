import 'package:flutter/material.dart';

class CropScreen extends StatefulWidget {
  const CropScreen({Key? key}) : super(key: key);

  @override
  State<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends State<CropScreen> {
  bool showResults = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC),
      body: Column(
        children: [
          // Header
          Container(
            height: 120,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/farm_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.black.withOpacity(0.1),
              padding: const EdgeInsets.only(top: 40, left: 16),
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Recommended Crops',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!showResults) ...[
                    const Center(
                      child: Text(
                        'Find Best Crop',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildInputRow('Location', 'Detect Location'),
                    const SizedBox(height: 15),
                    _buildOptionRow('Soil Type', ['Clay', 'Sandy', 'Loamy']),
                    const SizedBox(height: 15),
                    _buildOptionRow('Season', ['Kharif', 'Rabi']),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () => setState(() => showResults = true),
                      style: ElevatedButton.styleFrom(
                        primary: Colors.green.shade800,
                        onPrimary: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Get Recommendation', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ] else ...[
                    _buildCropCard('Rice', 'Yield: High', 'Water Need: Medium', Icons.rice_bowl),
                    _buildCropCard('Maize', 'Yield: Medium', 'Water Need: Low', Icons.grass),
                    _buildCropCard('Groundnut', 'Yield: High', 'Water Need: Low', Icons.bubble_chart),
                  ]
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInputRow(String label, String action) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(action, style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
        ],
      ),
    );
  }

  Widget _buildOptionRow(String label, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        Row(
          children: options.map((opt) => Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: opt == options[0] ? Colors.green.shade800 : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(opt, style: TextStyle(color: opt == options[0] ? Colors.white : Colors.black87, fontWeight: FontWeight.bold)),
            ),
          )).toList(),
        )
      ],
    );
  }

  Widget _buildCropCard(String title, String yield, String water, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 40, color: Colors.green.shade800),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(yield, style: const TextStyle(color: Colors.black54)),
                Text(water, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
