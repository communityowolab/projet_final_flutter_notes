import 'package:flutter/material.dart';
import '../models/note.dart';
import '../database/note_database.dart';
import 'edit_note_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  // Charger toutes les notes
  Future<void> _loadNotes() async {
    final data = await NoteDatabase.instance.readAllNotes();
    setState(() {
      notes = data;
    });
  }

  // Supprimer une note
  Future<void> _deleteNote(int id) async {
    await NoteDatabase.instance.delete(id);
    _loadNotes();
  }

  // Naviguer vers l'écran d'ajout/modification
  Future<void> _navigateToEdit({Note? note}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditNotePage(note: note),
      ),
    );
    _loadNotes(); // recharger après retour
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Notes"),
      ),
      body: notes.isEmpty
          ? const Center(child: Text("Aucune note pour le moment"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      "${note.content}\n${note.date}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToEdit(note: note),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteNote(note.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToEdit(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
