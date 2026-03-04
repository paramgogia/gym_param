import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';

class AddExerciseScreen extends StatefulWidget {
  final String dayId;
  const AddExerciseScreen({super.key, required this.dayId});

  @override
  State<AddExerciseScreen> createState() => _AddExerciseScreenState();
}

class _AddExerciseScreenState extends State<AddExerciseScreen> {
  final _nameController = TextEditingController();
  final _setsController = TextEditingController(text: '3');
  final _repsController = TextEditingController(text: '10');
  final _urlController = TextEditingController();
  String? _localImagePath;
  bool _useUrl = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _localImagePath = picked.path;
        _useUrl = false;
        _urlController.clear();
      });
    }
  }

  void _save() {
    if (_nameController.text.trim().isEmpty) return;
    final imagePath = _useUrl
        ? (_urlController.text.trim().isNotEmpty
            ? _urlController.text.trim()
            : null)
        : _localImagePath;

    context.read<WorkoutProvider>().addExercise(
          widget.dayId,
          _nameController.text.trim(),
          _setsController.text.trim(),
          _repsController.text.trim(),
          imagePath,
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Add Exercise',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save',
                style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
                _nameController, 'Exercise Name', 'e.g. Bench Press'),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                    child: _buildTextField(_setsController, 'Sets', '3',
                        isNumber: true)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildTextField(_repsController, 'Reps', '10',
                        isNumber: true)),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Exercise Image (optional)',
                style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: [
                _tab('📁 Gallery', !_useUrl,
                    () => setState(() => _useUrl = false)),
                const SizedBox(width: 10),
                _tab('🌐 URL', _useUrl, () => setState(() => _useUrl = true)),
              ],
            ),
            const SizedBox(height: 14),
            if (_useUrl)
              _buildTextField(_urlController, 'Image URL', 'https://...')
            else
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: Colors.white24, style: BorderStyle.solid),
                  ),
                  child: _localImagePath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(File(_localImagePath!),
                              fit: BoxFit.cover))
                      : const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate,
                                color: Colors.orange, size: 40),
                            SizedBox(height: 8),
                            Text('Tap to pick from gallery',
                                style: TextStyle(color: Colors.white38)),
                          ],
                        ),
                ),
              ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _save,
                child: const Text('Add Exercise',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String label, bool active, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.orange : Colors.white10,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(label,
              style: TextStyle(
                  color: active ? Colors.black : Colors.white54,
                  fontWeight: FontWeight.w600)),
        ),
      );

  Widget _buildTextField(TextEditingController ctrl, String label, String hint,
          {bool isNumber = false}) =>
      TextField(
        controller: ctrl,
        style: const TextStyle(color: Colors.white),
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: const TextStyle(color: Colors.white54),
          hintStyle: const TextStyle(color: Colors.white24),
          filled: true,
          fillColor: Colors.white10,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
        ),
      );
}
