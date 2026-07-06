import 'package:flutter/material.dart';
import '../../models/project.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final List<Project> projects = [];

  void addProject() {
    setState(() {
      projects.add(
        Project(
          id: DateTime.now().toString(),
          name: 'Projekt ${projects.length + 1}',
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FensterPro – Projekte')),
      body: projects.isEmpty
          ? const Center(child: Text('Noch keine Projekte'))
          : ListView.builder(
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(projects[index].name),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: addProject,
        child: const Icon(Icons.add),
      ),
    );
  }
}