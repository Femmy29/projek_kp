import 'package:flutter/material.dart';
import 'employee_list_page.dart';
import 'add_employee_page.dart';

class CEODashboard extends StatelessWidget {
  final String token;
  const CEODashboard({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CEO Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => EmployeeListPage(token: token)),
                );
              },
              child: const Text("Lihat Daftar Karyawan"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => AddEmployeePage(token: token)),
                );
              },
              child: const Text("Tambah Karyawan Baru"),
            ),
          ],
        ),
      ),
    );
  }
}
