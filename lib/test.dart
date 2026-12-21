import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MenuPage(),
    );
  }
}
// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('เมนู')),
        body: Column(children: [
          ElevatedButton(
              onPressed: () { Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> Calculate1Page()),
              );
              },
              child: Text("กิโลเมตรเป็นไมล์")
          )
        ],)
    );
  }
}
// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}
class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่ = กว้าง * ยาว
  // output = input1 * input2

//======ประกาศตัวแปร========
  final  kmController = TextEditingController();
  final  mController = TextEditingController();

  double area = 0 ;
  double km = 0;
  double m = 1.609 ;

  void calculate(){
    double km = double.tryParse(kmController.text) ?? 0;
    double m= double.tryParse(mController.text) ?? 0;



    setState(() {
      area = km * m ;
    });
  }
//========สร้างหน้าจอ==========

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แปลงกิโลเมตรเป็นไมล์')),
      body: Column(
        children: [
          Text("กว้าง ${km} เมตร ยาว ${m} เมตร"),
          Text("พื้นที่สี่เหลี่ยม เท่ากับ ${area} ตารางเมตร"),
          TextField(
            controller: kmController  ,
            decoration:  InputDecoration(
                label: Text("กิโลเมตร)"),
                icon: Icon(Icons.looks_one),
                iconColor: Colors.blue
            ),
          ),
          TextField(
            controller: mController,
            decoration:  InputDecoration(
                label: Text("ไมล์"),
                icon: Icon(Icons.looks_two),
                iconColor: Colors.blue
            ),
          ),
          ElevatedButton(
              onPressed: calculate,
              child: Text("คำนวน")
          )
        ],
      ),
    );
  }
}