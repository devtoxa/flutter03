import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Fruit02());
}

class Fruit02 extends StatelessWidget {
  const Fruit02({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Fruit', home: const MyFruit02());
  }
}

class Fruit {
  final String name;
  final String price;
  Fruit(this.name, this.price);
}

class MyFruit02 extends StatefulWidget {
  const MyFruit02({super.key});

  @override
  State<MyFruit02> createState() => _MyFruit02State();
}

class _MyFruit02State extends State<MyFruit02> {
  final List<Fruit> _fruits = [
    Fruit('사과', '3000원'),
    Fruit('수박', '25000원'),
    Fruit('포도', '7000원'),
  ];
  void _addFruit(String name, String price) {
    if (name.trim().isEmpty) return;
    final formattedPrice = price.trim().isEmpty ? '가격 미정' : price.trim();
    setState(() {
      _fruits.add(Fruit(name.trim(), formattedPrice));
    });
  }

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  //다이얼 로그 띄우기 함수
  void _showAddDialog() {
    //팝업창 초기화
    _nameController.clear();
    _priceController.clear();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('새 파일 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min, //팝업창 높이를 내용물 크기에 맞게
            children: [
              TextField(
                controller: _nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '과일 이름',
                  hintText: '예 : 딸기',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: '가격',
                  hintText: '예 : 8,000원',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) {
                  // 엔터키 치면 추가
                  _addFruit(_nameController.text, _priceController.text);
                  Navigator.of(dialogContext).pop();
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('취소'),
            ),
            ElevatedButton(
              onPressed: () {
                _addFruit(_nameController.text, _priceController.text);
                Navigator.of(dialogContext).pop(); //추가 후 팝업 닫기
              },
              child: Text('추가'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MyFruit02 Fruit + Fruit 팝업 추가'),
        centerTitle: true,
      ),
      body: _fruits.isEmpty
          ? const Center(child: Text('우측 하단 + 버튼을 눌러 항목을 추가하세요'))
          : ListView.builder(
              itemCount: _fruits.length,
              itemBuilder: (BuildContext context, int index) {
                final item = _fruits[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item.price),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          _fruits.removeAt(index); //삭제후 자동 UI 갱신
                        });
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
