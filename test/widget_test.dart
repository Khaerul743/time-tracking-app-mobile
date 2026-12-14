import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:timer_app/main.dart';
import 'package:timer_app/models/project.dart';
import 'package:timer_app/models/task.dart';
import 'package:timer_app/models/time_entry.dart';
import 'package:timer_app/providers/time_entry_provider.dart';
import 'package:timer_app/services/storage_service.dart';

class _InMemoryStorageService implements StorageService {
  final List<Project> _projects = [];
  final List<Task> _tasks = [];
  final List<TimeEntry> _entries = [];

  @override
  Future<void> init() async {}

  @override
  Future<List<Project>> getProjects() async => _projects;

  @override
  Future<void> insertProject(Project project) async => _projects.add(project);

  @override
  Future<void> deleteProject(String id) async =>
      _projects.removeWhere((p) => p.id == id);

  @override
  Future<List<Task>> getTasks() async => _tasks;

  @override
  Future<void> insertTask(Task task) async => _tasks.add(task);

  @override
  Future<void> deleteTask(String id) async =>
      _tasks.removeWhere((t) => t.id == id);

  @override
  Future<List<TimeEntry>> getTimeEntries() async => _entries;

  @override
  Future<void> insertTimeEntry(TimeEntry entry) async => _entries.add(entry);

  @override
  Future<void> deleteTimeEntry(String id) async =>
      _entries.removeWhere((e) => e.id == id);
}

void main() {
  testWidgets('HomeScreen displays empty state initially', (
    WidgetTester tester,
  ) async {
    final provider = TimeEntryProvider(_InMemoryStorageService());

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const TimeTrackerApp(),
      ),
    );

    expect(find.text('Time Tracking'), findsOneWidget);
    expect(find.text('No time entries yet!'), findsOneWidget);
    expect(
      find.text('Tap the + button to add your first entry.'),
      findsOneWidget,
    );
  });
}
