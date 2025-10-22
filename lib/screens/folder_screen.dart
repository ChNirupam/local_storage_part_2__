import 'package:flutter/material.dart';
import '../repository/folder_repository.dart';
import '../models/folder_model.dart';
import 'card_screen.dart';

class FolderScreen extends StatefulWidget {
  const FolderScreen({super.key});

  @override
  State<FolderScreen> createState() => _FolderScreenState();
}

class _FolderScreenState extends State<FolderScreen> {
  final repo = FolderRepository();
  List<Folder> folders = [];

  @override
  void initState() {
    super.initState();
    _loadFolders();
  }

  Future<void> _loadFolders() async {
    final data = await repo.getAllFolders();
    setState(() => folders = data);
  }

  Future<void> _deleteFolder(int id) async {
    await repo.deleteFolder(id);
    _loadFolders();
  }

  void _showDeleteConfirm(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Folder'),
        content: const Text('Delete this folder and all its cards?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              await _deleteFolder(id);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Folders')),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: folders.length,
        itemBuilder: (_, index) {
          final folder = folders[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CardScreen(folder: folder))),
            child: Card(
              child: Stack(
                children: [
                  Center(child: Text(folder.name, style: const TextStyle(fontSize: 18))),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _showDeleteConfirm(folder.id!),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
