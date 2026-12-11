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

class TodoItem {
  String title;
  bool isDone;
  TodoItem({required this.title, this.isDone = false});
}

class _MyTodo01State extends State<MyTodo01> {
  // 데이터
  final List<TodoItem> _todos = [
    TodoItem(title: 'StatelessWidget 개념 익히기', isDone: true),
    TodoItem(title: 'Scaffold로 화면 구성하기'),
  ];
  // 텍스트 입력 컨트롤러
  final TextEditingController _textController = TextEditingController();
  void _addTodo(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _todos.add(TodoItem(title: text));
      _textController.clear();
    });
  }

  void _toggleTodo(int index) {
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;
    });
  }

  void _deleteTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  // 중료시 컨트롤러 해제 (메모리 누수 방지 위해)
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('오늘의 할일'), centerTitle: true),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Todo를 입력하세요',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: _addTodo,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _addTodo(_textController.text),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 20,
                    ),
                  ),
                  child: const Text('추가'),
                ),
              ],
            ),
          ),
          //해야 할 일 목록 영역 ( 남은 영역 전체 차지)
          Expanded(
            child: _todos.isEmpty
                ? const Center(child: Text('등록된 할 일이 없습니다.'))
                : ListView.builder(
                    itemCount: _todos.length,
                    itemBuilder: (context, index) {
                      final todo = _todos[index];
                      return ListTile(
                        leading: Checkbox(
                          value: todo.isDone,
                          // (_) 는 콜백함수가 넘겨주는 인자 값을 사용하지 않고 무시
                          onChanged: (_) => _toggleTodo(index),
                        ),
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: todo.isDone ? Colors.grey : Colors.black,
                          ),
                        ),
                        trailing: IconButton(
                          onPressed: () => _deleteTodo(index),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
