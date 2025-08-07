import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker_app/screens/task_management_screen.dart';

import '../models/project.dart';

import '../providers/time_entry_providers.dart';
import 'add_time_entry_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedProjectId = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);

    final grouped = groupBy(provider.entries, (e) => e.projectId);
    final filteredGroups = _selectedProjectId == 'all'
        ? grouped
        : Map.fromEntries(
        grouped.entries.where((entry) => entry.key == _selectedProjectId));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text("⏱️ Time Tracker",
            style: TextStyle(fontWeight: FontWeight.bold)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'All Entries'),
            Tab(text: 'Group By Project'),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              child: Center(
                child: Text("📋 Menu",
                    style: TextStyle(fontSize: 20, color: Colors.white)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text("Add Entry"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AddTimeEntryScreen()));

              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Manage Projects"),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ProjectTaskManagementScreen()));
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          provider.entries.isEmpty
              ? const Center(child: Text("No entries found."))
              : ListView.separated(
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: provider.entries.length,
            itemBuilder: (context, index) {
              final e = provider.entries[index];
              final project = provider.projects.firstWhere(
                      (p) => p.id == e.projectId,
                  orElse: () => Project(id: '', name: 'Unknown Project'));
              final task = provider.tasks.firstWhere(
                      (t) => t.id == e.taskId,
                  orElse: () => Task(id: '', projectId: '', name: 'Unknown Task'));

              return Card(
                elevation: 3,
                color: const Color(0xFFE0EAF0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: Text("${task.name}",
                      style: const TextStyle(
                          fontSize: 14,fontWeight: FontWeight.bold)),
                  subtitle: Text("${project.name} • ${e.hours.toStringAsFixed(1)} hrs"),
                  leading: const Icon(Icons.timer_outlined,
                      color: Colors.blueGrey),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.deleteEntry(e.id);
                    },
                  ),
                ),
              );
            },
          ),
          filteredGroups.isEmpty
              ? const Center(child: Text("No tasks found."))
              : Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Select Project",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  value: _selectedProjectId,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedProjectId = value;
                      });
                    }
                  },
                  items: [
                    const DropdownMenuItem(
                      value: 'all',
                      child: Text('All Projects'),
                    ),
                    ...provider.projects.map(
                          (project) => DropdownMenuItem(
                        value: project.id,
                        child: Text(project.name),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemCount: filteredGroups.length,
                  itemBuilder: (context, index) {
                    final entry = filteredGroups.entries.elementAt(index);
                    final project = provider.projects.firstWhere(
                            (p) => p.id == entry.key,
                        orElse: () => Project(id: '', name: 'Unknown Project'));
                    final total = entry.value
                        .fold(0.0, (sum, e) => sum + e.hours);

                    return Card(
                      elevation: 4,
                      color: const Color(0xFFE0EAF0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ExpansionTile(
                        leading: const Icon(Icons.folder, color: Colors.blueGrey),
                        title: Text(project.name,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(
                            "Total Hours: ${total.toStringAsFixed(1)} | Tasks: ${entry.value.length}"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_forever, color: Colors.red),
                          onPressed: () {
                            provider.deleteProject(project.id);
                          },
                        ),
                        children: entry.value.map((e) {
                          final task = provider.tasks.firstWhere(
                                  (t) => t.id == e.taskId,
                              orElse: () => Task(id: '', projectId: '', name: 'Unknown Task'));
                          return ListTile(
                            leading: const Icon(Icons.task, color: Colors.black54),
                            title: Text(task.name),
                            subtitle: Text("Hours: ${e.hours.toStringAsFixed(1)}"),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () {
                                provider.deleteTask(task.id);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){},child: Icon(Icons.add,color: Colors.white,),backgroundColor: Colors.blueGrey,),

    );
    
  }
}