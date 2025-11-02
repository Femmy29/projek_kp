import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class AddEmployeePage extends StatefulWidget {
  const AddEmployeePage({super.key, required String token});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  final nik = TextEditingController();
  final nama = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  String token = ""; // nanti isi dari login

  save() async {
    Map data = {
      "nik": nik.text,
      "nama": nama.text,
      "email": email.text,
      "password": password.text,
      "role": "karyawan"
    };

   var res = await ApiService.register(
  nik: nik.text,
  nama: nama.text,
  email: email.text,
  password: password.text,
  role: "karyawan"
);

    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res["message"].toString()))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Employee")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nik, decoration: const InputDecoration(labelText: "NIK")),
            TextField(controller: nama, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: password, decoration: const InputDecoration(labelText: "Password")),

            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: save,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
