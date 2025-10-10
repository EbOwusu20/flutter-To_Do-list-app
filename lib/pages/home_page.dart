import 'package:flutter/material.dart';
import 'package:flutter_application_5/Utilities/dialog_box.dart';
import 'package:flutter_application_5/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  final List _task = [
    ["Make Tutorials", false],
    ["Do an Exercise", false]
  ];

  void _checkboxChanged(bool? value, int index) {
    setState(() {
      _task[index][1] = !_task[index][1];
    });
  }

  void newTaskAdded() {
    setState(() {
      _task.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  void createNewTask() {
    showDialog(
        context: context,
        builder: (context) {
          return DialogBox(
            controller: _controller,
            onSave: newTaskAdded,
            onCancel: () => Navigator.of(context).pop(),
          );
        });
  }

  void deleteTask(int index) {
    setState(() {
      _task.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.yellow[200],
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: Text("TO DO "),
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: createNewTask,
          child: Icon(Icons.add),
        ),
        body: ListView.builder(
            itemCount: _task.length,
            itemBuilder: (context, index) {
              return TodoTile(
                taskName: _task[index][0],
                taskCompleted: _task[index][1],
                onChanged: (value) => _checkboxChanged(value, index),
                deleteFunction: (context) => deleteTask(index),
              );
            }));
  }
}
