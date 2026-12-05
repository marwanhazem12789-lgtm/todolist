import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:todolist/Provider/Todo_Provider.dart';

class TodoScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "ToDayDo",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      body: Container(
        decoration: BoxDecoration(color: Colors.teal),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Consumer<TodoProvider>(
              builder: (context, value, child) {
                if (value.todoModel == null) {
                  value.getall();
                  return CircularProgressIndicator();
                }
                return ListView.builder(
                  itemCount: value.todoModel!.data.length,

                  itemBuilder: (context, index) {
                    final data = value.todoModel!.data[index];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 4),
                      child: Card(
                        elevation: 4,
                        child: ListTile(
                          leading: Text(
                            data["title"],
                            style: TextStyle(fontSize: 20),
                          ),
                          trailing: SizedBox(
                            width: 200,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    TextEditingController edittitle =
                                        TextEditingController(
                                          text: data["title"],
                                        );
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text("Edit Task"),
                                          content: TextField(
                                            controller: edittitle,
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: Text("Cancel"),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                value.Updatetask(
                                                  id: data["id"],
                                                  task: edittitle.text,
                                                );
                                                Navigator.pop(context);
                                              },
                                              child: Text("Save"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  icon: Icon(Icons.edit),
                                ),
                                IconButton(
                                  onPressed: () {
                                    value.deletetask(id: data["id"]);
                                  },
                                  icon: Icon(Icons.delete, color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: Consumer<TodoProvider>(
        builder: (context, Provider, child) {
          return FloatingActionButton(
            onPressed: () {
              TextEditingController createtitle = TextEditingController();
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Create Task"),
                    content: TextField(
                      controller: createtitle,
                      decoration: InputDecoration(border: OutlineInputBorder()),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Provider.Create(task: createtitle.text);
                          Navigator.pop(context);
                        },
                        child: Text("Create"),
                      ),
                    ],
                  );
                },
              );
            },
            backgroundColor: Colors.red,
            child: Icon(Icons.add, color: Colors.white),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
//////
}
