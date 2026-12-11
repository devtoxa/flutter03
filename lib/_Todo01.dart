import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Todo01());
}

class Todo01 extends StatelessWidget {
  const Todo01({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TODO APP 01',
      debugShowCheckedModeBanner: false,
      home: const MyTodo01(),
    );
  }
}

class MyTodo01 extends StatefulWidget {
  const MyTodo01({super.key});
  @override
  State<MyTodo01> createState() => _MyTodo01State();
}

class _MyTodo01State extends State<MyTodo01> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
