import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class TodoPage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do Tugas Pemograman Mobile A       (Irgiyansyah Ahmad Fahrezy - D121231115) "),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              provider.setFilter(value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'all', child: Text("All")),
              PopupMenuItem(value: 'active', child: Text("Active")),
              PopupMenuItem(value: 'done', child: Text("Done")),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Input tugas
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Tambah tugas (min. 3 karakter)",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    provider.addTodo(controller.text);
                    controller.clear();
                  },
                ),
              ),
            ),
          ),
          // Daftar tugas
          Expanded(
            child: ListView.builder(
              itemCount: provider.todos.length,
              itemBuilder: (context, index) {
                final todo = provider.todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) => provider.toggleDone(index),
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.deleteTodo(index);

                      // SnackBar + Undo
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text("Item dihapus"),
                          action: SnackBarAction(
                            label: "Undo",
                            onPressed: () {
                              // Bisa ditambahkan logic undo
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          // Jumlah tugas aktif
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Jumlah tugas aktif: ${provider.activeCount}"),
          ),
        ],
      ),
    );
  }
}
