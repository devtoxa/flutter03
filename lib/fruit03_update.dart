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

//데이터모델( 수정을 final 생략)
class Fruit {
  String name;
  String price;
  Fruit(this.name, this.price);
}

class MyFruit03 extends StatefulWidget {
  const MyFruit03({super.key});

  @override
  State<MyFruit03> createState() => _MyFruit03State();
}

class _MyFruit03State extends State<MyFruit03> {
  //1. 어댑터에 넣을 데이터
  final List<Fruit> _fruits = [
    Fruit('사과', '3,000원'),
    Fruit('수박', '25,000원'),
    Fruit('포도', '7,000원'),
  ];
  //입력창 제어 컨트롤러
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  //2. 추가팝업(index가 없음) or 수정팝업 (index 있음) ====>
  void _showFruitDialog({int? index}) {
    final bool isEditMode = index != null;
    if (isEditMode) {
      //수정
      _nameController.text = _fruits[index].name;
      _priceController.text = _fruits[index].price;
    } else {
      //추가 ==> 입력창 비우기
      _nameController.clear();
      _priceController.clear();
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isEditMode ? '과일 정보 수정' : '새 과일 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '과일이름',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _priceController,
                autofocus: false,
                decoration: const InputDecoration(
                  labelText: '가격',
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
                final name = _nameController.text.trim();
                if (name.isEmpty) return;

                final price = _priceController.text.trim().isEmpty
                    ? '가격 미정'
                    : _priceController.text.trim();
                setState(() {
                  if (isEditMode) {
                    //수정
                    _fruits[index] = Fruit(name, price);
                  } else {
                    //추가
                    _fruits.add(Fruit(name, price));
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
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('과일 추가 수정'), centerTitle: true),
      body: _fruits.isEmpty
          ? const Center(child: Text('우측 하단 + 버튼을 눌러 항목을 추가하세요'))
          : ListView.builder(
              itemCount: _fruits.length,
              itemBuilder: (BuildContext content, int index) {
                final item = _fruits[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: ListTile(
                    onTap: () => _showFruitDialog(index: index), //클릭하면 수정 팝업 호출
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item.price),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          _fruits.removeAt(index);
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
        onPressed: () => _showFruitDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
