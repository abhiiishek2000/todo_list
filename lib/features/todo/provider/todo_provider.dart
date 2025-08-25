import 'package:flutter/foundation.dart';

import '../models/todo_model.dart';

class TodoProvider extends ChangeNotifier {
  final List<TodoModel> _taskList = [];

  List<TodoModel> get taskList => _taskList;

  bool _isLoading = false;

  bool get getIsLoading => _isLoading;


  Future<void> getTaskList() async {
    try {
      setLoading(true);
      // Implement later
    } catch (e){

    }
  }

  Future<void> addTask(TodoModel data) async {
    setLoading(true);
    await Future.delayed(const Duration(seconds: 3), () {

    });
    _taskList.add(data);
    setLoading(false);
  }

  void setLoading(bool loading){
    _isLoading = loading;
    notifyListeners();
  }

}
