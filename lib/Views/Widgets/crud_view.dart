import 'package:appexample/Models/TaskModel.dart';
import 'package:flutter/material.dart';

class CRUDScreen extends StatefulWidget {
  const CRUDScreen({super.key});
  @override
  State<CRUDScreen> createState() => _CRUDScreenState();
}

class _CRUDScreenState extends State<CRUDScreen> {
  List<TaskModel> taskList = [];
  final TextEditingController _taskController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("CRUD Operation App"),
          SizedBox(height: 200),
          TextField(controller: _taskController),
          TextField(controller: _descController),
          GestureDetector(
            onTap: () {
              setState(() {
                taskList.add(
                  TaskModel(
                    task: _taskController.text,
                    description: _descController.text,
                  ),
                );
              });
            },
            child: Text("Submit Task"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: taskList.length,
              itemBuilder: (context, index) {
                final taskData = taskList[index];
                return ListTile(
                  leading: IconButton(
                    onPressed: () {
                      _taskController.text = taskData.task;
                      _descController.text = _descController.text;
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 250,
                                width: 500,

                                child: Column(
                                  children: [
                                    TextField(controller: _taskController),
                                    TextField(controller: _descController),

                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text("Cancel"),
                                        ),
                                        Spacer(),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {});
                                            taskList[index].task =
                                                _taskController.text;
                                            taskList[index].description =
                                                _descController.text;
                                            Navigator.pop(context);
                                          },
                                          child: Text("Done"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.drive_file_rename_outline),
                  ),
                  title: Text(
                    taskData.task,
                    style: TextStyle(color: Colors.red),
                  ),
                  subtitle: Text(
                    taskData.description,
                    style: TextStyle(color: Colors.red),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {});
                      taskList.removeAt(index);
                    },
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
