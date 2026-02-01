import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_app/src/models/user_model.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final keyform = GlobalKey<FormState>();
  TextEditingController txtuser = TextEditingController();
  TextEditingController txtemail = TextEditingController();
  TextEditingController txtphone = TextEditingController();
  TextEditingController txtadd = TextEditingController();
  TextEditingController txtpwd = TextEditingController();
  bool isShowPwd = true;
  bool isUpdate = false;
  int? updateIndex;

  List<UserModel> userInfo = [];

  void clearForm() {
    txtuser.clear();
    txtpwd.clear();
    txtemail.clear();
    txtphone.clear();
    txtadd.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: keyform,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Center(
                child: Text(
                  'RIGESTER',
                  style: TextStyle(fontSize: 24, color: Colors.green),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  labelText: "enter your username",
                  labelStyle: TextStyle(color: Colors.green),
                  prefixIcon: Icon(Icons.person),
                ),
                controller: txtuser,
                validator: (val) {
                  if (val!.isEmpty) {
                    return "username is require";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  labelText: "enter your email",
                  labelStyle: TextStyle(color: Colors.green),
                  prefixIcon: Icon(Icons.email),
                ),
                controller: txtemail,
                validator: (val) {
                  if (val!.isEmpty) {
                    return "email is require";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  labelText: "enter your phone number",
                  labelStyle: TextStyle(color: Colors.green),
                  prefixIcon: Icon(Icons.phone),
                ),
                controller: txtphone,
              ),
              SizedBox(height: 15),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  labelText: "enter your address",
                  labelStyle: TextStyle(color: Colors.green),
                  prefixIcon: Icon(Icons.map),
                ),
                controller: txtadd,
              ),
              SizedBox(height: 15),
              TextFormField(
                obscureText: isShowPwd,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                  labelText: "enter your password",
                  labelStyle: TextStyle(color: Colors.green),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isShowPwd = !isShowPwd;
                      });
                    },
                    icon: Icon(Icons.remove_red_eye),
                  ),
                ),
                controller: txtpwd,
                validator: (val) {
                  if (val!.isEmpty) {
                    return "password is require";
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  if (keyform.currentState!.validate()) {
                    if (isUpdate && updateIndex != null) {
                      // Update existing user
                      setState(() {
                        userInfo[updateIndex!] = UserModel(
                          id: userInfo[updateIndex!].id,
                          username: txtuser.text,
                          email: txtemail.text,
                          password: txtpwd.text,
                          address: txtadd.text,
                          phone: txtphone.text,
                        );
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("User updated successfully"),
                        ),
                      );
                    } else {
                      // Register new user
                      UserModel user = UserModel(
                        id: Random().nextInt(999),
                        username: txtuser.text,
                        email: txtemail.text,
                        password: txtpwd.text,
                        address: txtadd.text,
                        phone: txtphone.text,
                      );

                      setState(() {
                        userInfo.add(user);
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("User registered successfully"),
                        ),
                      );
                    }
                    clearForm();
                    setState(() {
                      isUpdate = false;
                      updateIndex = null;
                    });
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.green,
                  ),
                  width: double.infinity,
                  height: 50,
                  child: Center(
                    child: Text(
                      isUpdate ? 'UPDATE USER' : 'REGISTER',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 2),
              Container(
                height: 300,
                child: ListView.builder(
                  itemCount: userInfo.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      elevation: 3,
                      child: ListTile(
                        leading: Icon(Icons.person, size: 60),
                        title: Text(
                          userInfo[index].username,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userInfo[index].email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(userInfo[index].address.toString()),
                            Text(userInfo[index].phone.toString()),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  isUpdate = true;
                                  updateIndex = index;

                                  txtuser.text = userInfo[index].username;
                                  txtemail.text = userInfo[index].email;
                                  txtphone.text = userInfo[index].phone
                                      .toString();
                                  txtadd.text = userInfo[index].address
                                      .toString();
                                  txtpwd.text = userInfo[index].password;
                                });
                              },
                              child: Icon(Icons.edit, color: Colors.blue),
                            ),

                            SizedBox(width: 8),
                            InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text("Confirm Delete"),
                                    content: Text(
                                      "Are you sure you want to delete this user?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            userInfo.removeAt(index);
                                          });
                                          Navigator.pop(context);
                                        },
                                        child: Text(
                                          "Delete",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              child: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
