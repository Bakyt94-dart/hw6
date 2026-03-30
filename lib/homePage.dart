import 'package:flutter/material.dart';
import 'drawerApp.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  Widget chatTile(String name, String message, String time) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade200,
        child: Text(name[0]),
      ),
      title: Text(name),
      subtitle: Text(message),
      trailing: Text(time),
    );
  }

  Widget callTile(String name, String date, IconData icon) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade200,
        child: Text(name[0]),
      ),
      title: Text(name),
      subtitle: Text(date),
      trailing: Icon(icon, color: Colors.green),
    );
  }

  Widget contactTile(String name) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade200,
        child: Text(name[0]),
      ),
      title: Text(name),
      subtitle: const Text('в сети'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView(
        children: [
          chatTile('Amir', 'Салам алейкум', '00:01'),
          Divider(),
          chatTile('Flutter Group', 'Можно ссылку на урок', '19:02'),
          Divider(),
          chatTile('Мама', 'Где ты', '23:23'),
        ],
      ),
      ListView(
        children: [
          callTile('Мама', 'Сегодня', Icons.call_made),
          callTile('Amir', 'Вчера', Icons.call_received),
        ],
      ),
      ListView(
        children: [
          contactTile('Amir'),
          contactTile('Bro'),
          contactTile('Мама'),
        ],
      ),
    ];

    final titles = ['Telegram', 'Звонки', 'Контакты'];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
      ),

      drawer: DrawerApp(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
      ),

      body: pages[_index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          setState(() => _index = i);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Контакты'),
        ],
      ),
    );
  }
}