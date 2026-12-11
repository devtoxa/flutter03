import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter MyTodo', home: const MyTodo());
  }
}

//데이터모델( 수정을 final 생략)
class TodoItem {
  String title;
  bool isDone;
  TodoItem({required this.title, this.isDone = false});
}

class MyTodo extends StatefulWidget {
  const MyTodo({super.key});

  @override
  State<MyTodo> createState() => _MyTodoState();
}

class _MyTodoState extends State<MyTodo> {
  //1. 어댑터에 넣을 데이터
  final List<TodoItem> _todos = [
    TodoItem(title: '사과주스 만들기', isDone: false),
    TodoItem(title: '수박주스 만들기', isDone: false),
    TodoItem(title: '포도주스 만들기', isDone: false),
  ];
  //입력창 제어 컨트롤러
  final TextEditingController _titleController = TextEditingController();

  //2. 추가팝업(index가 없음) or 수정팝업 (index 있음) ====>
  void _showTodoItemDialog() {
    _titleController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('새 할일 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '새 할일',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text('취소'),
            ),
            ElevatedButton(
              onPressed: () {
                final title = _titleController.text.trim();
                if (title.isEmpty) return;

                setState(() {
                  //추가
                  _todos.add(TodoItem(title: title, isDone: false));
                });
                Navigator.of(dialogContext).pop();
              },
              child: Text('추가'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _toggleTodo(int index) {
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo 수정'), centerTitle: true),
      body: _todos.isEmpty
          ? const Center(child: Text('우측 하단 + 버튼을 눌러 항목을 추가하세요'))
          : ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (BuildContext content, int index) {
                final item = _todos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: ListTile(
                    onTap: () => _toggleTodo(index),
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: item.isDone ? Colors.grey : Colors.black,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          _todos.removeAt(index);
                        });
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        // index를 넘기지 않으면(null) '추가 모드'로 팝업 실행
        onPressed: () => _showTodoItemDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
