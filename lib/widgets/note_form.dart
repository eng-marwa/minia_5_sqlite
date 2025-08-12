import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/crud.dart';
import 'package:minia_5_sqlite/db/db_helper.dart';
import 'package:minia_5_sqlite/model/note.dart';
import 'package:minia_5_sqlite/utils/app_validation.dart';
import 'package:minia_5_sqlite/utils/context_extension.dart';
import 'package:minia_5_sqlite/utils/date_time_manager.dart';

class NoteForm extends StatefulWidget {
  const NoteForm({super.key});

  @override
  State<NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<NoteForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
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
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                Note newNote = Note(
                  title: _titleController.text,
                  content: _contentController.text,
                  createdAt: DateTimeManager.getCurrentDateTime(),
                );
                addNewNote(newNote);
              }
            },
            child: Text('Save Note'),
          ),
        ],
      ),
    );
  }

  Future<void> addNewNote(Note newNote) async {
    await Crud.instance.addNote(newNote);
    clearFormFields();
    if(mounted) {
      context.showSnackBar('Note added successfully!');
    }
  }

  void clearFormFields() {
    _titleController.clear();
    _contentController.clear();
  }
}
