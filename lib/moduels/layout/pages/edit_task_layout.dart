import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/models/task_model.dart';
import 'package:todo/moduels/layout/manger/edit_provider.dart';

class EditTaskLayout extends StatefulWidget {
  static const String routeName = 'edit';

  EditTaskLayout({super.key});

  @override
  State<EditTaskLayout> createState() => _EditTaskLayoutState();
}

class _EditTaskLayoutState extends State<EditTaskLayout> {
  EditProvider provider = EditProvider();

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context).size;
    var theme = Theme.of(context);
    if (provider.task == null) {
      var task = ModalRoute.of(context)?.settings.arguments as TaskModel;
      provider.initTAsk(task);
    }
    return ChangeNotifierProvider(
      create: (context) => provider,
      child: Consumer<EditProvider>(
        builder: (context, value, child) =>Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            elevation: 0,
            title: const Text(
              'Edit Task',
              style: TextStyle(fontSize: 25),
            ),
          ),
          body: Stack(
            children: [
              Container(
                color: Colors.blue,
                height: mediaQuery.height * 0.2,
              ),
              Container(
                height: mediaQuery.height * 0.7,
                margin: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
                padding: const EdgeInsets.all(15),
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30), color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("Edit Task"),
                    Form(
                      key: provider.formKey,
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: TextFormField(
                            controller: provider.titleController,
                            validator: (value) =>
                                provider.textValidation(value ?? ""),
                            autovalidateMode: AutovalidateMode.onUserInteraction,
                            decoration:
                            const InputDecoration(hintText: 'This is title'),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: TextFormField(
                            controller: provider.descController,
                            validator: (value) =>
                                provider.textValidation(value ?? ""),
                            autovalidateMode: AutovalidateMode.onUserInteraction,
                            decoration: const InputDecoration(
                                hintText: 'This is description'),
                          ),
                        ),
                      ]),
                    ),
                    SizedBox(
                      height: mediaQuery.height * 0.05,
                    ),
                    const Row(
                      children: [
                        Text("Select Date"),
                      ],
                    ),
                    SizedBox(
                      height: mediaQuery.height * 0.01,
                    ),
                    InkWell(
                        onTap: () {
                          showDatePickerOnScreen();
                        },
                        child: Text(
                          DateFormat.yMMMd().format(provider.selectedDate),
                          style:
                          const TextStyle(color: Colors.grey, fontSize: 20),
                        )),
                    SizedBox(
                      height: mediaQuery.height * 0.05,
                    ),
                    const Row(
                      children: [
                        Text("Select Time"),
                      ],
                    ),
                    SizedBox(
                      height: mediaQuery.height * 0.01,
                    ),
                    InkWell(
                      onTap: () {
                        showTimePickerOnScreen();
                      },
                      child: Text(
                        provider.selectedTime.format(context),
                        style: const TextStyle(color: Colors.grey, fontSize: 20),
                      ),
                    ),
                    // SizedBox(
                    //   height: mediaQuery.height * 0.09,
                    // ),
                    const Spacer(
                      flex: 2,
                    ),

                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25))),
                        onPressed: () {
                          provider.updateTask();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            provider.isUpdating
                                ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                                : const Text(
                              "Save Changes",
                              style: TextStyle(fontSize: 25),
                            ),
                          ],
                        )),
                    const Spacer(flex: 1),
                  ],
                ),
              )
            ],
          ),
        ) ,

      ),
    );
  }

  void showDatePickerOnScreen() async {
    var date = await showDatePicker(
        context: context,
        initialDate: provider.selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(
          const Duration(days: 365),
        ));
    provider.selectedDate = date!;
  }

  void showTimePickerOnScreen() async {
    var time = await showTimePicker(
      context: context,
      initialTime: provider.selectedTime,
    );
    provider.selectedTimeString=time!.format(context);
    provider.selectedTime = time!;
  }
}
