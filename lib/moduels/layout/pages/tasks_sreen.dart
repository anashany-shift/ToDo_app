import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/moduels/layout/manger/provider.dart';
import 'package:todo/moduels/layout/pages/widget/CustomCardTask.dart';
import 'package:todo/moduels/layout/pages/widget/add_tsk_widget.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        return Column(
          children: [
            Stack(
              alignment: const Alignment(0, 2.4),
              children: [
                Container(
                  height: 187,
                  width: double.infinity,
                  color: Colors.blue,
                  child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40.0),
                        child: Text(
                          'Hi , ${provider.user?.name.toUpperCase()??""}',
                          style: const TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onDoubleTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return ChangeNotifierProvider.value(
                            value: provider, child: const AddTaskWidget());
                      },
                    );
                  },
                  child: EasyInfiniteDateTimeLine(
                    firstDate:FirebaseAuth.instance.currentUser!.metadata.creationTime!,
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    showTimelineHeader: false,
                    focusDate:provider.selectedDate,
                    onDateChange: provider.setDate,
                    activeColor: const Color(0xff18447c),
                    dayProps: EasyDayProps(
                        todayHighlightStyle: TodayHighlightStyle.withBackground,
                        todayHighlightColor: const Color(0xff76c0f6),
                        inactiveDayStyle: DayStyle(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15)))),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 80,
            ),
            StreamBuilder(
              stream: provider.getTask(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (snapshot.hasError) {
                  return const Text("has Error");
                } else {
                  List<TaskModel> tasks =
                      snapshot.data!.docs.map((e) => e.data()).toList();
                  return Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return CustomCardTask(taskModel: tasks[index]);
                      },
                      itemCount: tasks.length,
                    ),
                  );
                }
              },
            )
          ],
        );
      },
    );
  }
}
