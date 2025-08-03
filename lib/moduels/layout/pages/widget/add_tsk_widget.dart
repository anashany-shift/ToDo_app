import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/setting_provider/setting_provider.dart';

import '../../manger/provider.dart';

class AddTaskWidget extends StatelessWidget {
  const AddTaskWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var settingProvider = Provider.of<SettingProvider>(context);
    var theme=Theme.of(context);
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              const Text("Add New Task"),
              TextField(
                controller: provider.titleController,
                decoration: const InputDecoration(
                    hintText: 'Title',
                   ),
                style:theme.textTheme.bodyMedium
              ),
              const SizedBox(
                height: 20,
              ),
              TextField(
                controller: provider.descController,
                decoration: const InputDecoration(hintText: 'Decs',

                ),
                style:theme.textTheme.bodySmall

                ),

              const SizedBox(
                height: 20,
              ),
              const Text(
                'Selected Date',
                style: TextStyle(fontSize: 20),
              ),
              InkWell(
                  onTap: () {
                    showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate:
                                DateTime.now().add(const Duration(days: 365)),
                            initialDate: provider.selectedDatePiker)
                        .then((value) {
                      provider.setDatePiker(value!);
                    });
                  },
                  child: Text(
                    provider.selectedDatePiker.toString().substring(0, 10),
                    style: const TextStyle(fontSize: 20),
                  )),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'Selected time',
                style: TextStyle(fontSize: 20),
              ),
              InkWell(
                  onTap: () {
                    showTimePicker(context: context, initialTime: provider.time)
                        .then((value) {
                      provider.setTime(value!);
                    });
                  },
                  child: Text(
                    '  ${provider.time.hour}:${provider.time.minute}',
                    style: const TextStyle(fontSize: 20),
                  )),
              const Spacer(),
              ElevatedButton(
                  onPressed: () {
                    provider.addTask();
                    Navigator.pop(context);
                  },
                  child: const Text('Add Task'))
            ],
          ),
        );
      },
    );
  }
}
