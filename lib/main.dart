import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> data = [
    {"title": "Varsi", "desc": "Lagi di kampus nih"},
    {"title": "Etaa", "desc": "Nanti kita kerjain tugas ya"},
    {"title": "Irenn", "desc": "Udah makan belum?"},
    {"title": "Nur", "desc": "Aku lagi di jalan"},
    {"title": "Putri", "desc": "Besok masuk jam berapa?"},
    {"title": "Dea", "desc": "Aku lagi di rumah"},
    {"title": "Cinta", "desc": "Tugasnya udah selesai?"},
    {"title": "Fatih", "desc": "Nanti ketemu ya"},
    {"title": "Rizieq", "desc": "Aku di perpustakaan"},
    {"title": "Hana", "desc": "Jangan lupa makan ya"},
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 219, 219),
      appBar: AppBar(
        title: Text("Chat List"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return ChatItem(
            title: data[index]["title"]!,
            desc: data[index]["desc"]!,
          );
        },
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String title;
  final String desc;

  const ChatItem({
    super.key,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(0xFFE3F2FD),
            child: Text(
              title[0],
              style: TextStyle(
                color: Color.fromARGB(255, 255, 175, 175),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(color: Colors.grey[600]),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}