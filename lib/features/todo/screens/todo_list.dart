import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/features/todo/models/todo_model.dart';
import 'package:todo/features/todo/provider/todo_provider.dart';
import 'package:todo/features/todo/screens/todo_add_form.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (context) => const TodoAddForm())),
      ),
      body: Consumer<TodoProvider>(builder: (context, data, child) {
        return data.taskList.isEmpty
            ? const Center(
                child: Text('No task, please add'),
              )
            : ListView.builder(
                itemCount: data.taskList.length,
                itemBuilder: (context, int index) {
                  return _buildTodoItem(data.taskList[index]);
                });
      }),
    );
  }

  Widget _buildTodoItem(TodoModel todo) {
    return ListTile(
      title: Text(todo.task),
      subtitle: Text('${todo.createdAt}'),
      trailing: const Icon(Icons.delete),
    );
  }
}
