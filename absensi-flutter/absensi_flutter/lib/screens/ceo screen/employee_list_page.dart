import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class EmployeeListPage extends StatefulWidget {
  final String token;
  const EmployeeListPage({super.key, required this.token});

  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  List employees = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    var res = await ApiService.getEmployees(widget.token);
    setState(() {
      employees = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Karyawan"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, "/addEmployee").then((value) {
                loadData(); // refresh setelah nambah karyawan
              });
            },
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: employees.isEmpty
          ? const Center(child: Text("Belum ada karyawan"))
          : ListView.builder(
              itemCount: employees.length,
              itemBuilder: (c, i) {
                var e = employees[i];
                return ListTile(
                  title: Text(e['nama']),
                  subtitle: Text("NIK: ${e['nik']}"),
                  onTap: () {
                    Navigator.pushNamed(context, "/employeeDetail", arguments: e);
                  },
                );
              },
            ),
    );
  }
}
