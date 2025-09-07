import 'package:flutter/material.dart';
import '../models/note.dart';
import '../database/note_database.dart';

class EditNotePage extends StatefulWidget {
  final Note? note;

  const EditNotePage({super.key, this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
    }
  }

  Future<void> _saveNote() async {
    if (_formKey.currentState!.validate()) {
      final now = DateTime.now().toString();
      if (widget.note == null) {
        // ➡️ Ajouter une nouvelle note
        await NoteDatabase.instance.create(
          Note(
            title: _titleController.text,
            content: _contentController.text,
            date: now,
          ),
        );
      } else {
        // ➡️ Modifier une note existante
        await NoteDatabase.instance.update(
          Note(
            id: widget.note!.id,
            title: _titleController.text,
            content: _contentController.text,
            date: now,
          ),
        );
      }

      Navigator.pop(context); // retour à la liste
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Nouvelle Note" : "Modifier Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Titre"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Le titre est obligatoire" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(labelText: "Contenu"),
                maxLines: 5,
                validator: (value) =>
                    value == null || value.isEmpty ? "Le contenu est obligatoire" : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveNote,
                child: const Text("Enregistrer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
