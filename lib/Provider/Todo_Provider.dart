import 'package:material_ui/material_ui.dart';
import 'package:todolist/Model/todo_model.dart';
import 'package:todolist/Service/Tofo_Service.dart';

class TodoProvider extends ChangeNotifier {
  TodoModel? todoModel;

  Future<void> getall() async {
    todoModel = await TodoService.getall();
  }

  Future<void> Create({required String task}) async {
    await TodoService.createtask(task: task);
    await getall();
  }

  Future<void> Updatetask({required int id, required String task}) async {
    await TodoService.Updatetask(id: id, task: task);
    await getall();
  }

  Future<void> deletetask({required int id}) async {
    await TodoService.deletetask(id: id);
    await getall();
  }
}
