
import 'dart:convert';

import 'package:flutter/material.dart';

import 'notice.dart';
import 'notice_api.dart';

class NoticeFormScreen extends StatefulWidget {
  const NoticeFormScreen({super.key});

  @override
  State<NoticeFormScreen> createState() =>
      _NoticeFormScreenState();
}

class _NoticeFormScreenState extends State<NoticeFormScreen> {
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final messageController = TextEditingController();

  bool isLoading = false;

  Future<void> submitNotice() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final response = await postNotice(
        titleController.text.trim(),
        messageController.text.trim(),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);

        final notice = Notice.fromJson(data);

        if (!mounted) return;

        Navigator.pop(context, notice);
      } else {
        throw Exception(
          'Failed to post notice: ${response.statusCode}',
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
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
      appBar: AppBar(
        title: const Text('Post Notice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Notice Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter title';
                  }

                  if (value.trim().length < 5) {
                    return 'Title must be at least 5 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: messageController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notice Message',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter message';
                  }

                  if (value.trim().length < 10) {
                    return 'Message must be at least 10 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : submitNotice,
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Post Notice'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
