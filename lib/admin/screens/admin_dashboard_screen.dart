import 'package:flutter/material.dart';
import '../../features/projects/domain/models/project_model.dart';
import '../../features/projects/data/repositories/project_repository.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final ProjectRepository _repo = ProjectRepository();
  List<ProjectModel> _projects = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    setState(() => _isLoading = true);
    final projects = await _repo.getProjects();
    setState(() {
      _projects = projects;
      _isLoading = false;
    });
  }

  void _showProjectDialog({ProjectModel? project}) {
    final isEditing = project != null;
    final titleController = TextEditingController(text: project?.title ?? '');
    final descController = TextEditingController(text: project?.description ?? '');
    final techController = TextEditingController(text: project?.techStack.join(', ') ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1F2833),
        title: Text(isEditing ? "Edit Project" : "Add Project", style: const TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Description', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
              TextField(
                controller: techController,
                decoration: const InputDecoration(labelText: 'Tech Stack (comma separated)', labelStyle: TextStyle(color: Colors.white70)),
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final newModel = ProjectModel(
                id: isEditing ? project.id : DateTime.now().millisecondsSinceEpoch.toString(),
                title: titleController.text,
                description: descController.text,
                imageUrl: project?.imageUrl ?? 'assets/images/placeholder.png',
                techStack: techController.text.split(',').map((e) => e.trim()).toList(),
                problemStatement: project?.problemStatement ?? '',
                roleAndLeadership: project?.roleAndLeadership ?? '',
                keyFeatures: project?.keyFeatures ?? [],
                challengesAndSolutions: project?.challengesAndSolutions ?? '',
                measurableImpact: project?.measurableImpact ?? '',
                keyLearnings: project?.keyLearnings ?? '',
              );
              Navigator.pop(ctx);
              
              if (isEditing) {
                await _repo.updateProject(newModel);
              } else {
                await _repo.addProject(newModel);
              }
              _loadProjects(); // Reload UI
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteProject(String id) async {
    await _repo.deleteProject(id);
    _loadProjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0C10),
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: TextStyle(color: Color(0xFF66FCF1))),
        backgroundColor: const Color(0xFF1F2833),
        iconTheme: const IconThemeData(color: Color(0xFF66FCF1)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF66FCF1),
        onPressed: () => _showProjectDialog(),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: Color(0xFF66FCF1)))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _projects.length,
            itemBuilder: (context, index) {
              final project = _projects[index];
              return Card(
                color: const Color(0xFF1F2833),
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(project.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Text(project.techStack.join(', '), style: const TextStyle(color: Colors.white70)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blueAccent),
                        onPressed: () => _showProjectDialog(project: project),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => _deleteProject(project.id),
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
