import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class TfliteService {
  late Interpreter _interpreter;
  late List<String> _labels;

  Future<void> loadModel() async {
    try {
      // Load the TFLite model and allocate tensors
      _interpreter = await Interpreter.fromAsset('assets/model.tflite');
      print('Model loaded successfully');

      // Load the labels
      final labelsData = await rootBundle.loadString('assets/labels.txt');
      _labels = labelsData.split('\n').where((label) => label.isNotEmpty).toList();
      print('Labels loaded successfully');
    } catch (e) {
      print('Error loading model: $e');
    }
  }

  Future<String?> runInference(File imageFile) async {
    if (_interpreter == null) {
      print('Interpreter not initialized');
      return null;
    }

    // --- Pre-processing the image ---

    // 1. Decode the image to a format the `image` package can handle
    final imageBytes = await imageFile.readAsBytes();
    final originalImage = img.decodeImage(imageBytes);
    if (originalImage == null) {
      return null;
    }

    // 2. Resize the image to the size the model expects (e.g., 224x224)
    // The user might need to change this depending on their model's input requirements.
    final inputSize = _interpreter.getInputTensor(0).shape[1]; // e.g., 224
    final resizedImage = img.copyResize(originalImage, width: inputSize, height: inputSize);

    // 3. Convert the image to a byte buffer of Float32
    final byteBuffer = ByteData(1 * inputSize * inputSize * 3 * 4); // 1*224*224*3*4 (float32)
    final buffer = byteBuffer.buffer.asFloat32List();
    int pixelIndex = 0;
    for (var y = 0; y < inputSize; y++) {
      for (var x = 0; x < inputSize; x++) {
        final pixel = resizedImage.getPixel(x, y);
        // Normalize pixel values to be between 0 and 1.
        // Some models might require normalization between -1 and 1.
        // The user should adjust this if needed.
        buffer[pixelIndex++] = img.getRed(pixel) / 255.0;
        buffer[pixelIndex++] = img.getGreen(pixel) / 255.0;
        buffer[pixelIndex++] = img.getBlue(pixel) / 255.0;
      }
    }

    // The TFLite model expects a 4D tensor [1, height, width, 3]
    final input = buffer.reshape([1, inputSize, inputSize, 3]);

    // --- Running Inference ---

    // The output is a 2D tensor [1, num_classes]
    final outputShape = _interpreter.getOutputTensor(0).shape;
    final output = List.filled(outputShape[0] * outputShape[1], 0.0).reshape(outputShape);

    _interpreter.run(input, output);

    // --- Post-processing the output ---

    // Get the probabilities from the output tensor
    final probabilities = output[0] as List<double>;

    // Find the index of the highest probability
    double highestProb = 0;
    int bestIndex = -1;
    for (int i = 0; i < probabilities.length; i++) {
      if (probabilities[i] > highestProb) {
        highestProb = probabilities[i];
        bestIndex = i;
      }
    }

    if (bestIndex != -1) {
      return _labels[bestIndex];
    }

    return null;
  }

  void dispose() {
    _interpreter.close();
  }
}
