import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud/services.dart';
import 'package:flutter/material.dart';

class Crudoperations extends StatefulWidget {
  const Crudoperations({super.key});

  @override
  State<Crudoperations> createState() => _CrudoperationsState();
}

class _CrudoperationsState extends State<Crudoperations> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  final formkey = GlobalKey<FormState>();
  void updatebox(DocumentSnapshot doc){
    name.text=doc['Name'];
    email.text=doc['Email'];
    phone.text=doc['Phone'];
    showDialog(context: context, builder:(context){return AlertDialog(content: Column(children: [
      SizedBox(height: 10,),
      TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "name is required";
                        }
                        return null;
                      },
                      controller: name,
                      decoration: InputDecoration(
                        hintText: "Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "email is required";
                        }
                        if (!value.contains("@")) {
                          return "invalid";
                        }
                        return null;
                      },
                      controller: email,
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      ),SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "phone number is required";
                        }
                        return null;
                      },
                      controller: phone,
                      decoration: InputDecoration(
                        hintText: "Phone No",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
updatedata(name.text, email.text, phone.text, context,doc!.id);
                      },
                      child: Text("Update student"),
                    ),
                    ],
                    ),
                    );}
                     );

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD Operation"),
        backgroundColor: Colors.deepPurple,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: Column(
                  children: [
                    SizedBox(height: 20),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "name is required";
                        }
                        return null;
                      },
                      controller: name,
                      decoration: InputDecoration(
                        hintText: "Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "email is required";
                        }
                        if (!value.contains("@")) {
                          return "invalid";
                        }
                        return null;
                      },
                      controller: email,
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "phone number is required";
                        }
                        return null;
                      },
                      controller: phone,
                      decoration: InputDecoration(
                        hintText: "Phone No",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        crudoperations(
                          name: name.text,
                          email: email.text,
                          phone: phone.text,
                          context: context,
                        );
                      },
                      child: Text("Add student"),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: CircleAvatar(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          child: Icon(Icons.add_circle_outlined),
        ),
      ),
      body: StreamBuilder(
        stream: getstudent(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final studentdata = snapshot.data!.docs;

          return ListView.builder(itemCount: studentdata.length,
            itemBuilder: (context, index) {
              return ListTile(trailing: Row(mainAxisSize:MainAxisSize.min ,
                children: [
                  IconButton(onPressed: () {
                    updatebox( studentdata[index]);
                  }, icon: Icon(Icons.edit,color: Colors.deepPurple,)),IconButton(onPressed: () {deletestu(studentdata[index].id);
                    
                  }, icon: Icon(Icons.delete,color: Colors.red,))
                ],
              ),title: Text(studentdata[index]['Name']),subtitle: Align(alignment: Alignment.bottomLeft,
                child: Column(
                  children: [
                    Text(studentdata[index]['Email'],),Text(studentdata[index]['Phone']),
                  ],
                ),
              ),
              );
              
            },
          );
        },
      ),
    );
  }
}
