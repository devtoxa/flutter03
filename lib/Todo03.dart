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
class Todo {
  String title;
  bool isDone;
  Todo({required this.title, this.isDone = false});
}

class MyTodo extends StatefulWidget {
  const MyTodo({super.key});

  @override
  State<MyTodo> createState() => _MyTodoState();
}

class _MyTodoState extends State<MyTodo> {
  //1. 어댑터에 넣을 데이터
  final List<Todo> _todos = [
    Todo(title: '사과주스 만들기'),
    Todo(title: '수박주스 만들기'),
    Todo(title: '포도주스 만들기'),
  ];
  //입력창 제어 컨트롤러
  final TextEditingController _titleController = TextEditingController();

  //2. 추가팝업(index가 없음) or 수정팝업 (index 있음) ====>
  void _showTodoDialog({int? index}) {
    final bool isEditMode = index != null;
    if (isEditMode) {
      //수정
      _titleController.text = _todos[index].title;
    } else {
      //추가 ==> 입력창 비우기
      _titleController.clear();
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isEditMode ? '새 할일 수정' : '새 할일 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '할일이름',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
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
                  if (isEditMode) {
                    //수정
                    _todos[index] = Todo(title: title);
                  } else {
                    //추가
                    _todos.add(Todo(title: title));
                  }
                });
                Navigator.of(dialogContext).pop();
              },
              child: Text(isEditMode ? '수정 완료' : '추가'),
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
      _todos[index].isDone = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TodoApp'), centerTitle: true),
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
                    onTap: () => _todos[index].isDone
                        ? ()
                        : _showTodoDialog(index: index), //클릭하면 수정 팝업 호출
                    leading: Checkbox(
                      value: item.isDone,
                      // (_) 는 콜백함수가 넘겨주는 인자 값을 사용하지 않고 무시
                      onChanged: (_) => _toggleTodo(index),
                    ),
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
        onPressed: () => _showTodoDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
