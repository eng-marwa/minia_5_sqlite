import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/crud.dart';
import 'package:minia_5_sqlite/model/note.dart';
import 'package:minia_5_sqlite/widgets/empty_view.dart';
import 'package:minia_5_sqlite/widgets/note_form.dart';
import 'package:minia_5_sqlite/widgets/note_list_view.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    getAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              //form
              NoteForm(),
              ValueListenableBuilder<List<Note>>(
                valueListenable: Crud.instance.noteNotifier,
                builder: (context, notes, child) =>
                    notes.isEmpty ? EmptyView() : NoteListView(notes: notes),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> getAllNotes() async {
    await Crud.instance.getAllNotes();
  }
}
