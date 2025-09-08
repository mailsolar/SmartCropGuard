import 'package:flutter/material.dart';

class XaiPage extends StatelessWidget {
  const XaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explainable AI (XAI)'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How the AI Works',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Our SmartCropGuard model uses a sophisticated deep learning architecture known as a Convolutional Neural Network (CNN). Here’s a simplified breakdown of how it identified the disease:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            _buildStep(
              icon: Icons.filter_1,
              title: '1. Image Input',
              description: 'The image you provided is fed into the model.'
            ),
            _buildStep(
              icon: Icons.filter_2,
              title: '2. Feature Extraction',
              description: 'The model scans the image for key features like spots, discoloration, and textures that are characteristic of various plant diseases.'
            ),
            _buildStep(
              icon: Icons.filter_3,
              title: '3. Pattern Recognition',
              description: 'It compares these extracted features against patterns it learned during its training on thousands of labeled images of healthy and diseased plants.'
            ),
            _buildStep(
              icon: Icons.filter_4,
              title: '4. Prediction',
              description: 'Based on the matching patterns, the model calculates the probability for each possible disease and outputs the one with the highest confidence score.'
            ),
            const SizedBox(height: 20),
            const Text(
              'In a future update, we will show a heatmap on your image, highlighting the exact regions the AI focused on to make its decision.',
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep({required IconData icon, required String title, required String description}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.green[700], size: 30),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
