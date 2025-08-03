import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/core/setting_provider/setting_provider.dart';
import 'package:todo/core/theme/app_theme.dart';
import 'package:todo/moduels/layout/manger/provider.dart';
import 'package:todo/moduels/layout/pages/edit_task_layout.dart';

class CustomCardTask extends StatelessWidget {
  TaskModel taskModel;
  CustomCardTask({
    required this.taskModel,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var settingProvider = Provider.of<SettingProvider>(context);
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Slidable(
            key: const ValueKey('Test'),
            startActionPane: ActionPane(
                motion: const ScrollMotion(),
                dismissible: DismissiblePane(onDismissed: () {
                  provider.deleteTask(taskModel.id);
                }),
                children: [
                  SlidableAction(
                    onPressed: (context) {
                      provider.deleteTask(taskModel.id);
                    },
                    borderRadius: BorderRadius.circular(15),
                    backgroundColor: Colors.red,
                    icon: Icons.delete,
                    label: 'Delete',
                  ),
                  SlidableAction(
                    onPressed: (_) {
                      Navigator.pushNamed(context, EditTaskLayout.routeName,arguments: taskModel);
                     // FirebaseFunctions.mainTaskFunction();
                    },
                    borderRadius: BorderRadius.circular(15),
                    backgroundColor: Colors.green,
                    icon: Icons.edit,
                    label: 'Edit',
                  )
                ]),
            child: Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.symmetric(horizontal: 15),
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: settingProvider.isDark()
                    ? AppTheme.darkPrimaryColor
                    : AppTheme.lightSecondryColor,
              ),
              child: Row(
                children: [
                  Container(
                    height: 100,
                    width: 5,
                    decoration: BoxDecoration(
                        color: taskModel.isDone ? Colors.green : Colors.blue,
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        taskModel.title,
                        style: TextStyle(
                            fontSize: 20,
                            color:
                                taskModel.isDone ? Colors.green : Colors.blue,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        taskModel.desc,
                        style: const TextStyle(fontSize: 15),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(Icons.timelapse,
                              size: 20,
                              color: settingProvider.isDark()
                                  ? Colors.white
                                  : Colors.black),
                          Text(
                            taskModel.time,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      )
                    ],
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      provider.setDone(taskModel);
                    },
                    child: taskModel.isDone
                        ? const Text(
                            'Done.!',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          )
                        : Container(
                            width: 60,
                            height: 35,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.blue),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 25,
                            ),
                          ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
