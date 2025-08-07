import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/project.dart';
import '../providers/time_entry_providers.dart';

class ProjectTaskManagementScreen extends StatefulWidget {
  const ProjectTaskManagementScreen({super.key});
  @override
  State<ProjectTaskManagementScreen> createState() => _ProjectTaskManagementScreenState();
}

class _ProjectTaskManagementScreenState extends State<ProjectTaskManagementScreen> {
  final projectController = TextEditingController();
  final taskController = TextEditingController();
  String? selectedProjectId;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Projects & Tasks")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: projectController,
              decoration: InputDecoration(
                labelText: "New Project",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    provider.addProject(Project(id: DateTime.now().toString(), name: projectController.text));
                    projectController.clear();
                  },
                ),
              ),
            ),
            DropdownButton<String>(
              value: selectedProjectId,
              hint: const Text("Select Project"),
              isExpanded: true,
              items: provider.projects.map((p) => DropdownMenuItem(value: p.id, child: Text(p.name))).toList(),
              onChanged: (val) => setState(() => selectedProjectId = val),
            ),
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: "New Task",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_task),
                  onPressed: () {
                    if (selectedProjectId != null) {
                      provider.addTask(Task(id: DateTime.now().toString(), projectId: selectedProjectId!, name: taskController.text));
                      taskController.clear();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
