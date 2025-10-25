import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/story.dart';
import '../providers/story_provider.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _categoryController = TextEditingController();
  final _contentController = TextEditingController();
  final _readingTimeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final storyProvider = Provider.of<StoryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Story'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Add Story Form
            Expanded(
              child: SingleChildScrollView(
                child: _buildAddStoryForm(),
              ),
            ),

            // Add Button
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 20),
              child: ElevatedButton(
                onPressed: _addStory,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Add Story',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddStoryForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create New Story',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          _buildTextField(
            controller: _titleController,
            label: 'Story Title',
            hint: 'Enter story title',
          ),
          const SizedBox(height: 16),

          _buildTextField(
            controller: _authorController,
            label: 'Author',
            hint: 'Enter author name',
          ),
          const SizedBox(height: 16),

          _buildTextField(
            controller: _categoryController,
            label: 'Category',
            hint: 'e.g., Horror, Mystery, Ghost',
          ),
          const SizedBox(height: 16),

          _buildTextField(
            controller: _readingTimeController,
            label: 'Reading Time (minutes)',
            hint: 'e.g., 5',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),

          const Text(
            'Story Content',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _contentController,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: 'Write your story here...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.all(12),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter story content';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.all(12),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter $label';
            }
            if (keyboardType == TextInputType.number && int.tryParse(value) == null) {
              return 'Please enter a valid number';
            }
            return null;
          },
        ),
      ],
    );
  }

  void _addStory() {
    if (_formKey.currentState!.validate()) {
      final newStory = Story(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        author: _authorController.text,
        category: _categoryController.text,
        content: _contentController.text,
        readingTime: int.parse(_readingTimeController.text),
        createdAt: DateTime.now(),
      );

      Provider.of<StoryProvider>(context, listen: false).addStory(newStory);

      // Clear form
      _titleController.clear();
      _authorController.clear();
      _categoryController.clear();
      _contentController.clear();
      _readingTimeController.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Story added successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _categoryController.dispose();
    _contentController.dispose();
    _readingTimeController.dispose();
    super.dispose();
  }
}