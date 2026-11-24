import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'dandelion_theme.dart';

class StudentCrudPage extends StatefulWidget {
  const StudentCrudPage({super.key});

  @override
  State<StudentCrudPage> createState() => _StudentCrudPageState();
}

class _StudentCrudPageState extends State<StudentCrudPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _courseController = TextEditingController();
  late final CollectionReference<Map<String, dynamic>> _students;
  late final Stream<QuerySnapshot<Map<String, dynamic>>> _studentStream;
  String? _editingId;
  bool _saving = false;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser!.uid;
    _students = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('students');
    _studentStream = _students.snapshots();
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'This field is required.';
    if (text.length > 80) return 'Use no more than 80 characters.';
    return null;
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _clear() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _courseController.clear();
    setState(() => _editingId = null);
  }

  Future<void> _save() async {
    if (_saving || _deleting || !_formKey.currentState!.validate()) return;
    final id = _editingId;
    final data = {
      'name': _nameController.text.trim(),
      'course': _courseController.text.trim(),
    };
    setState(() => _saving = true);
    try {
      if (id == null) {
        await _students.add(data);
      } else {
        await _students.doc(id).update(data);
      }
      if (!mounted) return;
      _clear();
      _message(id == null ? 'Student added successfully.' : 'Student updated successfully.');
    } on FirebaseException catch (error) {
      if (mounted) _message('Save failed: ${error.code}');
    } catch (error) {
      if (mounted) _message('Save failed: $error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _edit(QueryDocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    _nameController.text = data['name'] as String? ?? '';
    _courseController.text = data['course'] as String? ?? '';
    setState(() => _editingId = document.id);
  }

  Future<void> _delete(QueryDocumentSnapshot<Map<String, dynamic>> document) async {
    if (_saving || _deleting) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Delete ${document.data()['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    setState(() => _deleting = true);
    try {
      await _students.doc(document.id).delete();
      if (!mounted) return;
      if (_editingId == document.id) _clear();
      _message('Student deleted successfully.');
    } on FirebaseException catch (error) {
      if (mounted) _message('Delete failed: ${error.code}');
    } catch (error) {
      if (mounted) _message('Delete failed: $error');
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final busy = _saving || _deleting;
    return Scaffold(
      appBar: AppBar(title: const Text('Student Records')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _editingId == null ? 'Add Student' : 'Edit Student',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      enabled: !busy,
                      validator: _validate,
                      decoration: const InputDecoration(
                        labelText: 'Student Name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _courseController,
                      enabled: !busy,
                      validator: _validate,
                      decoration: const InputDecoration(
                        labelText: 'Course',
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: busy ? null : _save,
                      icon: const Icon(Icons.save_outlined),
                      label: Text(_saving
                          ? 'Saving...'
                          : _editingId == null
                              ? 'Add Student'
                              : 'Update Student'),
                    ),
                    if (_editingId != null)
                      TextButton(
                        onPressed: busy ? null : _clear,
                        child: const Text('Cancel Edit'),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Saved Students',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _studentStream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Text('Unable to load records. Check your connection and database rules.');
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final documents = snapshot.data!.docs;
                  if (documents.isEmpty) {
                    return const Text('No student records yet.');
                  }
                  return Column(
                    children: documents.map((document) {
                      final data = document.data();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          key: ValueKey(document.id),
                          child: ListTile(
                            title: Text(data['name'] as String? ?? ''),
                            subtitle: Text(data['course'] as String? ?? ''),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: busy ? null : () => _edit(document),
                                  icon: const Icon(Icons.edit_outlined, color: DandelionTheme.ink),
                                ),
                                IconButton(
                                  tooltip: 'Delete',
                                  onPressed: busy ? null : () => _delete(document),
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
