import 'package:flutter/material.dart';
import 'package:todo/core/Exceptions/firebase_database_exception.dart';
import 'package:todo/core/Exceptions/opreation_time_out_exception.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/service/firebase_functions.dart';

class EditProvider extends ChangeNotifier {
  TaskModel? task;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isUpdating = false;
  String selectedTimeString = '';

  initTAsk(TaskModel task) {
    this.task = task;
    titleController.text = task.title;
    descController.text = task.desc;
    selectedDate = DateTime.fromMillisecondsSinceEpoch(task.date);
    selectedTime = TimeOfDay(
        hour: int.parse(task.time.split(":")[0]),
        minute: int.parse(task.time.split(":")[1]));
    selectedTimeString = task.time;
    notifyListeners();
  }

  updateTask() async {
    if (!isUpdating) {
      if (formKey.currentState!.validate()) {
        isUpdating = true;
        notifyListeners();
        task!.date = selectedDate.millisecondsSinceEpoch;
        task!.time = selectedTimeString;
        task!.title = titleController.text;
        task!.desc = descController.text;
        try {
          await FirebaseFunctions.updateTask(task!);
        } catch (e) {
          if (e is FirebaseDatabaseException) {
            print(e.errorMessage);
          } else if (e is OperationTimeOutException) {
            print(e.errorMassage);
          } else {
            print(e.toString());
          }
        } finally {
          isUpdating = false;
          notifyListeners();
        }
      }
    }
  }

  String? textValidation(String input) {
    if (input.isEmpty) {
      return 'field cant be empty';
    }
    return null;
  }
}
