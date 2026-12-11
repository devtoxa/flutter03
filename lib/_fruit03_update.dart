import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Fruit03());
}

class Fruit03 extends StatelessWidget {
  const Fruit03({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter MyFruit03', home: const MyFruit03());
  }
}

class MyFruit03 extends StatefulWidget {
  const MyFruit03({super.key});
  @override
  State<MyFruit03> createState() => _MyFruit03State();
}

class _MyFruit03State extends State<MyFruit03> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
