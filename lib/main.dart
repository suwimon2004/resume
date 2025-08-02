import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume',
      home: const MyProfilePage(),
    );
  }
}

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ประวัติส่วนตัว'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/Me.jpg'),
                ),
                SizedBox(height: 16),
                Text(
                  'ชื่อ: Suwimon Khaengkasikit',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'ภูมิลำเนา: กรุงเทพมหานคร',
                  style: TextStyle(fontSize: 16),
                ),
                Divider(height: 30, thickness: 1),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('งานอดิเรก:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('• อ่านหนังสือ\n• ฟังเพลง\n• นอน'),
                ),
                SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('ประวัติการศึกษา:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '• ประถม: โรงเรียนอนุบาลวัดหนองขุนชาติ(อุทิศพิทยาคาร)  ปีจบ 2559\n'
                    '• มัธยมต้น: โรงเรียนตลุกดู่วิทยาคม  ปีจบ 2562\n'
                    '• มัธยมปลาย: โรงเรียนตลุกดู่วิทยาคม  ปีจบ 2565',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
