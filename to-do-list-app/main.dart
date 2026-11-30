import 'package:flutter/material.dart';

// The app starts here.
void main() => runApp(const TodoApp());

// The model: the data for one task, kept separate from the widgets.
class Todo {
  Todo(this.title, {this.done = false});

  final String title;
  bool done;
}

// Sets up the theme and the single screen of the app.
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const TodoPage(),
    );
  }
}

// A StatefulWidget is used because the list of tasks changes.
class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  // The state: every task in the list.
  final List<Todo> todos = [];

  // Reads and clears the text field.
  final TextEditingController controller = TextEditingController();

  // The number of tasks that are not done yet.
  int get remaining => todos.where((todo) => !todo.done).length;

  // Frees the controller when the screen is closed.
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void addTodo() {
    // trim() removes spaces at the start and end.
    final title = controller.text.trim();

    // Empty or blank text is ignored.
    if (title.isEmpty) return;

    setState(() => todos.add(Todo(title)));
    controller.clear();
  }

  void toggleTodo(Todo todo, bool? value) {
    setState(() => todo.done = value ?? false);
  }

  void deleteTodo(Todo todo) {
    setState(() => todos.remove(todo));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do ($remaining left)'),
        centerTitle: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        // Stops the page from stretching too wide on big screens.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            children: [
              // The text field and the Add button.
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          labelText: 'New task',
                          border: OutlineInputBorder(),
                        ),
                        // Pressing Enter also adds the task.
                        onSubmitted: (_) => addTodo(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: addTodo,
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
              ),
              // The list takes up the rest of the screen.
              Expanded(
                child: todos.isEmpty ? const EmptyMessage() : buildList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Builds only the rows that are visible on the screen.
  Widget buildList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];

        return TodoTile(
          // A unique key tells Flutter which row belongs to which task.
          key: ObjectKey(todo),
          todo: todo,
          onChanged: (value) => toggleTodo(todo, value),
          onDelete: () => deleteTodo(todo),
        );
      },
    );
  }
}

// One row in the list: tick it to complete, swipe it to delete.
class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todo,
    required this.onChanged,
    required this.onDelete,
  });

  final Todo todo;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Dismissible(
      key: ObjectKey(todo),
      onDismissed: (_) => onDelete(),
      // Shown behind the row when swiping right.
      background: const DeleteBackground(alignment: Alignment.centerLeft),
      // Shown behind the row when swiping left.
      secondaryBackground: const DeleteBackground(
        alignment: Alignment.centerRight,
      ),
      child: Card(
        child: CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          value: todo.done,
          onChanged: onChanged,
          title: Text(
            todo.title,
            // Completed tasks are crossed out and faded.
            style: TextStyle(
              decoration: todo.done ? TextDecoration.lineThrough : null,
              color: todo.done ? colors.outline : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

// The red area with a bin icon that appears while swiping.
class DeleteBackground extends StatelessWidget {
  const DeleteBackground({super.key, required this.alignment});

  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: alignment,
      decoration: BoxDecoration(
        color: colors.error,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.delete, color: colors.onError),
    );
  }
}

// Shown when there are no tasks.
class EmptyMessage extends StatelessWidget {
  const EmptyMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Nothing to do. Add a task!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
