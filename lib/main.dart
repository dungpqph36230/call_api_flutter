import 'package:call_api_flutter/ScreenLogin.dart';
import 'package:call_api_flutter/new_screen.dart';
import 'package:call_api_flutter/new_screen_two.dart';
import 'package:call_api_flutter/projects.dart';
import 'package:call_api_flutter/user_item.dart';
import 'package:flutter/material.dart';

import 'expanded_flexible.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewScreen(),
    );
  }
}

class AccountPerson extends StatefulWidget {
  const AccountPerson({super.key});

  @override
  State<AccountPerson> createState() => _AccountPersonState();
}

class _AccountPersonState extends State<AccountPerson> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController addressController = TextEditingController();


  String gender = "Nam";

  String result = "";

  void confirm() {
    setState(() {
      result = """
        Tên: ${nameController.text}
        Tuổi: ${ageController.text}
        Địa chỉ: ${addressController.text}
        Giới tính: $gender
      """;
    });
  }

  void clearData() {
    setState(() {
      nameController.clear();
      ageController.clear();
      addressController.clear();
      gender = "Nam";
      result = "";
    });
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách thông tin cá nhân'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Tên',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: ageController,
                decoration: InputDecoration(
                  labelText: 'Tuổi',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: addressController,
                decoration: InputDecoration(
                  labelText: 'Địa chỉ',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(
                  labelText: "Giới tính",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Nam",
                    child: Text("Nam"),
                  ),
                  DropdownMenuItem(
                    value: "Nữ",
                    child: Text("Nữ"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),
        
              const SizedBox(height: 20),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: confirm,
                    child: const Text("Confirm"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: clearData,
                    child: const Text("Clear"),
                  ),
                ],
              ),
        
              const SizedBox(height: 20),
        
              Text(
                result,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



