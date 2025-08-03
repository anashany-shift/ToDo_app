import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/core/models/auth/pages/login_screen.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/models/user_model.dart';
import 'package:todo/core/service/firebase_functions.dart';
import 'package:todo/moduels/layout/pages/setting_screen.dart';
import 'package:todo/moduels/layout/pages/tasks_sreen.dart';

class MainProvider extends ChangeNotifier{
  int selectedIndex=0;
  DateTime selectedDate=DateTime.now();
  DateTime selectedDatePiker=DateTime.now();
  TimeOfDay time=TimeOfDay.now();
  UserModel? user;

  List<Widget>screens=[
    TasksScreen(),
    SettingScreen(),
  ];
  TextEditingController titleController=TextEditingController();
  TextEditingController descController=TextEditingController();

  void setIndex(int index){
    selectedIndex=index;
    notifyListeners();

  }

  void setDate(DateTime dateTime){
selectedDate=dateTime;
notifyListeners();

  }
  void  setDatePiker(DateTime dateTime){

    selectedDatePiker=dateTime;
    notifyListeners();
  }
void addTask()async{
    TaskModel taskModel=TaskModel(
        title: titleController.text,
        desc: descController.text,
        date: DateUtils.dateOnly(selectedDatePiker).millisecondsSinceEpoch,
        time: '${time.hour}:${time.minute}',
        isDone: false);
   await FirebaseFunctions.addTask(taskModel);
   titleController.clear();
   descController.clear();
   // notifyListeners();
}
  Stream<QuerySnapshot<TaskModel>>getTask(){
    return FirebaseFunctions.getTasks(selectedDate);

  }

  void  deleteTask(String id){
    FirebaseFunctions.deleteTask(id);
    // notifyListeners();
  }
  void setDone(TaskModel task){
    FirebaseFunctions.setDone(task);
    notifyListeners();
  }

  void setTime(TimeOfDay value) {
    time=value;
    notifyListeners();
  }
  void getUser()async{
    user=await FirebaseFunctions.getUser();
    notifyListeners();
  }



}
