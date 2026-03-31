// pages/notes_page.dart

import 'package:section5_crud/models/note.dart';
import 'package:section5_crud/models/note_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  // text controller to access what the user typed
  final textController = TextEditingController();
  final authorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    readNotes();
  }

  // create a note
  void createNote() {
    // clear controller
    textController.clear();
    authorController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
      title: Text("Add Quote"),
      content: Column(
          mainAxisSize: MainAxisSize.min, // Constrain height to content
          children: [
            TextField(
              controller: textController,
              maxLines: 5, // Or 'null' to let it grow automatically
              keyboardType: TextInputType.multiline,
              decoration: const InputDecoration(hintText: "Enter Quote..."),
            ),
            const SizedBox(height: 10), // Spacing between fields
            // Author Field
            TextField(
              controller: authorController,
              decoration: const InputDecoration(hintText: "Author name"),
            ),
          ],
        ),
        actions: [
          MaterialButton(
            onPressed: () {
              // add to db
              context.read<NoteDatabase>().addNote(textController.text, authorController.text);
              // clear controller
              textController.clear();
              authorController.clear();

              Navigator.pop(context);
            },
            child: const Text("Create"),
          )
        ],
      ),
    );
  }

  // read notes
  void readNotes() {
    context.read<NoteDatabase>().fetchNotes(); // Use read instead of watch
  }

  // update a note
  void updateNote(Note note) {
    textController.text = note.text;
    authorController.text = note.author;
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Update Quote"),
          content:
          Column(
            mainAxisSize: MainAxisSize.min, // Constrain height to content
            children: [
              TextField(
                controller: textController,
                maxLines: 5, // Or 'null' to let it grow automatically
                keyboardType: TextInputType.multiline,
                decoration: const InputDecoration(hintText: "Enter Quote..."),
              ),
              const SizedBox(height: 10), // Spacing between fields
              // Author Field
              TextField(
                controller: authorController,
                decoration: const InputDecoration(hintText: "Author name"),
              ),
            ],
          ),
          actions: [
            MaterialButton(
                onPressed: () {
                  context
                      .read<NoteDatabase>()
                      .updateNote(note.id, textController.text, authorController.text);
                  // clear controller
                  textController.clear();
                  authorController.clear();

                  Navigator.pop(context);
                },
                child: const Text("Update"))
          ],
        ));
  }

  // delete a note
  void deleteNote(int id) {
    context.read<NoteDatabase>().deleteNote(id);
  }

  @override
  Widget build(BuildContext context) {
    // note database
    final noteDatabase = context.watch<NoteDatabase>();


    // current notes
    List<Note> currentNotes = noteDatabase.currentNotes;

    return Scaffold(
        appBar: AppBar(title: const Text('Quotes Rumi')),
        floatingActionButton: FloatingActionButton(
          onPressed: createNote,
          child: const Icon(Icons.add),
        ),
        body: GridView.builder(
          itemCount: currentNotes.length,
          padding: const EdgeInsets.all(12),
          // This defines the grid structure
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,       // Number of columns
            crossAxisSpacing: 12,    // Horizontal space between items
            mainAxisSpacing: 12,     // Vertical space between items
            childAspectRatio: 0.85,  // Adjust this to make tiles taller or shorter
          ),
          itemBuilder: (context, index) {
            // get individual note
            final note = currentNotes[index];

            // Grid Item UI
            return Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Note text takes up remaining space
                    Expanded(
                      child: SingleChildScrollView( // Prevents overflow if text is very long
                  child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Main Note Text
                            Text(
                              note.text,
                              style: const TextStyle(fontSize: 16),
                              overflow: TextOverflow.fade,
                            ),

                            const SizedBox(height: 4), // Small gap

                            // Author Text
                            Text(
                              "By: ${note.author}",
                              style: const TextStyle(
                                fontSize: 12,
                                fontStyle: FontStyle.italic, // Makes it italic
                                color: Colors.grey,          // Optional: subtle color
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Action buttons at the bottom
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // edit button
                        IconButton(
                          onPressed: () => updateNote(note),
                          icon: const Icon(Icons.edit, size: 20),
                        ),
                        // delete button
                        IconButton(
                          onPressed: () => deleteNote(note.id),
                          icon: const Icon(Icons.delete, size: 20),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        // body: ListView.builder(
        //   itemCount: currentNotes.length,
        //   itemBuilder: (context, index) {
        //     // get individual note
        //     final note = currentNotes[index];
        //
        //     // list tile UI
        //     return ListTile(
        //       title: Text(note.text),
        //       trailing: Row(
        //         mainAxisSize: MainAxisSize.min,
        //         children: [
        //           // edit button
        //           IconButton(
        //               onPressed: () => updateNote(note),
        //               icon: const Icon(Icons.edit)),
        //           // delete button
        //           IconButton(
        //               onPressed: () => deleteNote(note.id),
        //               icon: const Icon(Icons.delete))
        //         ],
        //       ),
        //     );
        //   },
        // )
    );
  }
}