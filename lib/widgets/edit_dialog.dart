import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/crud.dart';
import 'package:minia_5_sqlite/model/note.dart';
import 'package:minia_5_sqlite/utils/app_validation.dart';
import 'package:minia_5_sqlite/utils/context_extension.dart';
import 'package:minia_5_sqlite/utils/date_time_manager.dart';

class EditDialog extends StatefulWidget {
  const EditDialog({super.key, required this.note});

  final Note note;

  @override
  State<EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<EditDialog> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final GlobalKey<FormState> _editFormKey = GlobalKey<FormState>();

  initState() {
    _titleController.text = widget.note.title;
    _contentController.text = widget.note.content;
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Note'),
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
        child: Form(
          key: _editFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                validator: (value) => AppValidation.validateText(value),
                decoration: InputDecoration(hintText: 'Title'),
                controller: _titleController,
              ),
              SizedBox(height: 10),
              TextFormField(
                validator: (value) => AppValidation.validateText(value),
                decoration: InputDecoration(hintText: 'Content'),
                controller: _contentController,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_editFormKey.currentState!.validate()) {
              Note newNote = widget.note.copyWith(
                title: _titleController.text,
                content: _contentController.text,
                updatedAt: DateTimeManager.getCurrentDateTime(),
              );
              updateNote(newNote);
            }
          },
          child: Text('Update'),
        ),
      ],
    );
  }

  Future<void> updateNote(Note newNote) async {
    await Crud.instance.updateNote(newNote);
    if (mounted) {
      context.showSnackBar('Note updated successfully!');
      Navigator.pop(context);
    }
  }
}
