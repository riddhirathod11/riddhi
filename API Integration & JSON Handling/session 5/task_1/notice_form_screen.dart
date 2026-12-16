1.<p>Create a Flutter project named 'society_notice_board' for a society you invent in an Indian city, and build `NoticeFormScreen` in 'lib/notice_form_screen.dart':
a Form with two TextFormFields, Title (required, at least 5 characters) and Message (required, at least 10 characters, `maxLines: 3`), and a 'Post Notice' button.
When validation passes, print both values to the console. Test with title 'Hi' (error), message 'Short' (error) and one valid notice. Constraint: Make no network 
call yet.</p>

  
import 'package:flutter/material.dart';

class NoticeFormScreen extends StatefulWidget {
  const NoticeFormScreen({super.key});

  @override
  State<NoticeFormScreen> createState() =>
      _NoticeFormScreenState();
}

class _NoticeFormScreenState extends State<NoticeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController messageController =
      TextEditingController();

  void postNotice() {
    if (_formKey.currentState!.validate()) {
      String title = titleController.text;
      String message = messageController.text;

      print('========== NEW NOTICE ==========');
      print('Title: $title');
      print('Message: $message');
      print('================================');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notice posted successfully!'),
        ),
      );

      titleController.clear();
      messageController.clear();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text('Green Valley Residency'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),

              const Text(
                'Post a Notice',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Share an important update with society members.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // Title Field
              const Text(
                'Notice Title',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'Enter notice title',
                  prefixIcon: const Icon(Icons.title),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Title is required';
                  }

                  if (value.trim().length < 5) {
                    return 'Title must be at least 5 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Message Field
              const Text(
                'Notice Message',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: messageController,
                maxLines: 3,

                decoration: InputDecoration(
                  hintText: 'Enter notice message',
                  prefixIcon: const Icon(Icons.message),
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Message is required';
                  }

                  if (value.trim().length < 10) {
                    return 'Message must be at least 10 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Post Notice Button
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  onPressed: postNotice,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: const Text(
                    'Post Notice',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
