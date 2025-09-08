import 'package:flutter/material.dart';
import 'dart:io';
import 'package:smart_crop_guard/pages/xai_page.dart';

class ResultPage extends StatelessWidget {
  final String imagePath;
  final String diseaseName;

  const ResultPage({
    super.key,
    required this.imagePath,
    required this.diseaseName,
  });

  // In a real app, this data would come from a database or API
  // based on the `diseaseName`.
  Map<String, Map<String, String>> getDiseaseDetails(String diseaseName) {
    // Example data. You should replace this with your actual data.
    return {
      'Tomato___Late_blight': {
        'causes': 'Caused by the oomycete Phytophthora infestans. It thrives in cool, moist conditions.',
        'effects': 'Causes lesions on leaves, stems, and fruits. Can lead to rapid crop destruction if not managed.',
        'solution': 'Apply fungicides preventively. Ensure good air circulation by spacing plants. Remove and destroy infected plants.',
      },
      'Potato___Early_blight': {
        'causes': 'Caused by the fungus Alternaria solani. Favored by warm, humid weather and plant stress.',
        'effects': 'Produces "target spot" lesions on lower leaves. Can reduce yield and tuber quality.',
        'solution': 'Rotate crops. Use resistant varieties. Apply fungicides when conditions are favorable for disease.',
      },
      'Corn_(maize)___Common_rust_': {
        'causes': 'Caused by the fungus Puccinia sorghi. Spores are windblown and infect corn plants.',
        'effects': 'Forms reddish-brown pustules on leaf surfaces. Severe infections can reduce photosynthesis and yield.',
        'solution': 'Plant resistant hybrids. Fungicide applications may be necessary in severe cases.',
      },
      'Default': {
        'causes': 'Information not available.',
        'effects': 'Information not available.',
        'solution': 'Information not available.',
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    final details = getDiseaseDetails(diseaseName)[diseaseName] ?? getDiseaseDetails(diseaseName)['Default']!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detection Result'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.file(
              File(imagePath),
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    diseaseName.replaceAll('___', ' - ').replaceAll('_', ' '),
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const Divider(height: 30, thickness: 1),
                  _buildDetailSection('Causes', details['causes']!),
                  _buildDetailSection('Effects', details['effects']!),
                  _buildDetailSection('Solution', details['solution']!),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.psychology),
          label: const Text('Explainable AI'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const XaiPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 18),
            backgroundColor: Colors.green[700],
            foregroundColor: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800]),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
        ],
      ),
    );
  }
}
