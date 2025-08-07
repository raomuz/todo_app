import 'package:flutter/material.dart';
import 'package:hive_database/boxes.dart';
import 'package:hive_database/model.dart';
import 'package:hive_database/screens/detailsscreen.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.red,
        title: Text(
          'Hive Database',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w900, fontSize: 25),
        ),
      ),
      body: ValueListenableBuilder<Box<NoteModel>>(
        valueListenable: Boxes.getdata().listenable(),
        builder: (context, box, _) {
          var data = box.values.toList().cast<NoteModel>();
          return ListView.builder(
              shrinkWrap: true,
              reverse: true,
              itemCount: box.length,
              itemBuilder: (context, index) {
                if ([index].isEmpty) {
                  return Center(child: Text('Create Notes'));
                } else {
                  return Padding(
                    padding: const EdgeInsets.only(top: 2, left: 10, right: 10),
                    child: SizedBox(
                      height: 60,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => DetailsScreen(
                                      titledetail: data[index].title,
                                      descriiptiondetail:
                                          data[index].description)));
                        },
                        child: Card(
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 20, right: 110, top: 3),
                                child: Text(
                                  data[index].title.toString(),
                                  maxLines: 1,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 20, top: 25, right: 110),
                                child: Text(
                                  data[index].description.toString(),
                                  maxLines: 1,
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                    onPressed: () {
                                      data[index].delete();
                                    },
                                    icon: Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    )),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 30),
                                  child: IconButton(
                                      onPressed: () {
                                        showEditDialouge(
                                            data[index],
                                            titlecontroller.text.toString(),
                                            descriptioncontroller.text
                                                .toString());
                                        titlecontroller.clear();
                                        descriptioncontroller.clear();
                                        titlecontroller.text =
                                            data[index].title;
                                        descriptioncontroller.text =
                                            data[index].description;
                                      },
                                      icon: Icon(
                                        Icons.edit,
                                        color: Colors.green,
                                      )),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }
              });
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        child: Icon(
          Icons.add,
          color: Colors.black,
        ),
        onPressed: () async {
          _showMyDialouge();
          titlecontroller.clear();
          descriptioncontroller.clear();
        },
      ),
    );
  }

  _showMyDialouge() async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Add Data'),
            actions: [
              TextFormField(
                controller: titlecontroller,
                decoration: InputDecoration(
                  helperText: 'Enter Title',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(
                height: 20,
                width: 20,
              ),
              TextFormField(
                controller: descriptioncontroller,
                decoration: InputDecoration(
                    helperText: 'Enter Description',
                    border: OutlineInputBorder()),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.blueAccent),
                      )),
                  TextButton(
                      onPressed: () {
                        final data = NoteModel(
                            title: titlecontroller.text,
                            description: descriptioncontroller.text);
                        final box = Boxes.getdata();
                        box.add(data);
                        data.save();
                        print(box);
                        titlecontroller.clear();
                        descriptioncontroller.clear();
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Add',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.blueAccent),
                      )),
                ],
              )
            ],
          );
        });
  }

  Future<void> showEditDialouge(
      NoteModel noteModel, String title, String description) async {
    titlecontroller.text = title;
    descriptioncontroller.text = description;
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Edit Data'),
            actions: [
              TextFormField(
                controller: titlecontroller,
                decoration: InputDecoration(
                  helperText: 'Enter Title',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(
                height: 20,
                width: 20,
              ),
              TextFormField(
                controller: descriptioncontroller,
                decoration: InputDecoration(
                    helperText: 'Enter Description',
                    border: OutlineInputBorder()),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.blueAccent),
                      )),
                  TextButton(
                      onPressed: () async {
                        noteModel.title = titlecontroller.text.toString();
                        noteModel.description =
                            descriptioncontroller.text.toString();
                        noteModel.save();
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Edit',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.blueAccent),
                      )),
                ],
              )
            ],
          );
        });
  }
}
