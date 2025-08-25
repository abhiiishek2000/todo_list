import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/features/todo/models/todo_model.dart';
import 'package:todo/features/todo/provider/todo_provider.dart';

class TodoAddForm extends StatefulWidget {
  const TodoAddForm({super.key});

  @override
  State<TodoAddForm> createState() => _TodoAddFormState();
}

class _TodoAddFormState extends State<TodoAddForm> {
  final TextEditingController _controller = TextEditingController();

  int id = 0;
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(hintText: 'Enter task name'),
                validator: (String? value) {
                  if (value!.trim().isEmpty) {
                    return 'Please enter task';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Consumer<TodoProvider>(builder: (context, provider, child) {
                return FilledButton(
                    onPressed: !provider.getIsLoading
                        ? () async {
                            // validation
                            if (formKey.currentState!.validate()) {
                              var data = TodoModel(
                                  id: id,
                                  task: _controller.text,
                                  createdAt: DateTime.now());
                              await Provider.of<TodoProvider>(context,
                                      listen: false)
                                  .addTask(data);
                              id++;

                              Navigator.pop(context);
                            } else {}
                          }
                        : null,
                    child: provider.getIsLoading
                        ? const Center(
                            child: SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator()),
                          )
                        : const Text("Add"));
              })
            ],
          ),
        ),
      ),
    );
  }
}
