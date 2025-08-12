import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/crud.dart';
import 'package:minia_5_sqlite/model/note.dart';
import 'package:minia_5_sqlite/utils/context_extension.dart';
import 'package:minia_5_sqlite/utils/date_time_manager.dart';
import 'package:minia_5_sqlite/widgets/edit_dialog.dart';

class NoteListView extends StatelessWidget {
  const NoteListView({super.key, required this.notes});

  final List<Note> notes;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: notes.length,
      separatorBuilder: (context, index) => Divider(color: Colors.grey[100]),
      itemBuilder: (context, index) =>
          ListTile(
            title: Text(notes[index].title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notes[index].content),
                SizedBox(height: 5),
                Text(
                  'Created at: ${DateTimeManager.formatDateTime(
                      notes[index].createdAt)}',
                ),
                if (notes[index].updatedAt != null)
                  Text('Updated at: ${DateTimeManager.formatDateTime(notes[index].updatedAt!)}'),
              ],
            ),
            trailing: SizedBox(
              width: 100,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () {
                      showEditDialog(context: context, note: notes[index]);
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _deleteNote(context, notes[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Future<void> _deleteNote(BuildContext context, Note not) async {
    await Crud.instance.deleteNote(not.id!);
    context.showSnackBar('Note deleted successfully');
  }

  void showEditDialog({required BuildContext context, required Note note}) {
    showDialog(context: context, builder: (context) => EditDialog(note: note,));
  }
}
