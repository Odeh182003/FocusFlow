import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final supabase = Supabase.instance.client;
  final TextEditingController _titlecontroller = TextEditingController();
  final TextEditingController _descriptioncontroller = TextEditingController();
  final TextEditingController _datecontroller = TextEditingController();
  DateTime todoDate = DateTime.now();
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        splashColor: Colors.white,
        backgroundColor: const Color.fromARGB(196, 24, 70, 108),
        onPressed: () async {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("What's Next?"),
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 15),
                    TextField(
                      controller: _titlecontroller,
                      decoration: InputDecoration(
                        label: Text("Title"),
                        prefix: Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Icon(Icons.title, color: Colors.black),
                        ),
                        hintText: 'Enter ToDo title',
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 124, 124, 124),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: _descriptioncontroller,
                      decoration: InputDecoration(
                        // hintMaxLines: 3,
                        label: Text("Description"),
                        prefix: Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Icon(Icons.description, color: Colors.black),
                        ),
                        hintText: "Enter TODO description",
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 124, 124, 124),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: _datecontroller,
                      readOnly: true,
                      onTap: () => _selectDate(context),
                      decoration: InputDecoration(
                        label: Text("Date & Time"),
                        prefix: Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Icon(Icons.date_range, color: Colors.black),
                        ),
                        hintText: "Select Date & Time",
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 124, 124, 124),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),

                actions: [
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              196,
                              51,
                              92,
                              125,
                            ),
                            fixedSize: Size(100, 25),
                            padding: EdgeInsets.all(9),
                          ),
                          onPressed: () => {
                            Navigator.pop(context),
                            setState(() {
                              _titlecontroller.clear();
                              _descriptioncontroller.clear();
                              _datecontroller.clear();
                            }),
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              196,
                              24,
                              70,
                              108,
                            ),
                            fixedSize: Size(100, 25),
                            padding: EdgeInsets.all(9),
                          ),
                          onPressed: () {
                            _addToDo();

                            Navigator.pop(context);
                          },
                          child: Text(
                            'Add',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );

          // final response = await supabase.from('notes').insert({'title':})
        },
        child: Icon(Icons.add, color: Colors.blueAccent),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF4A148C),
              Color.fromARGB(255, 3, 54, 84),
              Color.fromARGB(255, 0, 26, 41),
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _fetchToDo(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            final todos = snapshot.data ?? [];
            // isChecked = List<bool>.filled(todos.length, false);
            if (todos.isEmpty) {
              return Center(child: Image.asset('assets/empty_todo.png'));
            }
            SizedBox(height: 20);
            return ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 5,
                  child: ListTile(
                    style: ListTileStyle.drawer,
                    contentPadding: EdgeInsets.all(15),
                    tileColor: Colors.blueAccent.withOpacity(0.3),
                    title: Text(
                      todo['title'] ?? 'No Title',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(todo['note'] ?? 'No Description'),
                    leading: Checkbox(
                      value: selectedIndex == index,
                      onChanged: (bool? value) async {
                        setState(() {
                          selectedIndex = value == true ? index : null;
                          todos.removeAt(index);
                        });
                        if (value == true) {
                          await supabase
                              .from('notes')
                              .update({
                                'done_at': DateTime.now().toIso8601String(),
                                'done': true,
                              })
                              .eq('noteid', todo['noteid']);
                        } else {
                          await supabase
                              .from('notes')
                              .update({'done_at': null, 'done': true})
                              .eq('noteid', todo['noteid']);
                        }
                      },
                    ),
                    trailing: Text(
                      todo['due_at'] != null
                          ? '${todo['due_at'].toString().split('T').first} \n ${todo['due_at'].toString().split('T').last}'
                          : 'No Date',
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked == null || !mounted) return;
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null || !mounted) return;
    final DateTime finalDate = DateTime(
      picked.year,
      picked.month,
      picked.day,
      time.hour,
      time.minute,
    );
    setState(() {
      todoDate = finalDate;
      _datecontroller.text = todoDate.toString();
    });
  }

  Future<void> _addToDo() async {
    final title = _titlecontroller.text;
    final description = _descriptioncontroller.text;
    final date = _datecontroller.text;
    print(supabase.auth.currentUser!.id);
    try {
      if (supabase.auth.currentUser == null) {
        SnackBar(content: Text('No authenticated user found.'));
      } else {
        final response = await supabase.from("notes").insert({
          'writerid': supabase.auth.currentUser!.id,
          'title': title,
          'note': description,
          'created_at': DateTime.now().toIso8601String(),
          'due_at': date,
        }).select();
        print('ToDo Added: $response');
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('ToDo Added Successfully')));
        _titlecontroller.clear();
        _descriptioncontroller.clear();
        _datecontroller.clear();
      }
    } catch (e) {
      showAboutDialog(context: context, children: [Text(e.toString())]);
    }
  }

  Future<List<Map<String, dynamic>>> _fetchToDo() async {
    try {
      final response = await supabase
          .from("notes")
          .select()
          .eq('writerid', supabase.auth.currentUser!.id)
          .eq('done', false);
      return response.toList().cast<Map<String, dynamic>>();
    } catch (e) {
      print('Error fetching ToDos: $e');
      return [];
    }
  }
}
