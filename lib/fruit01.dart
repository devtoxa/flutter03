
import 'package:material_ui/material_ui.dart';

void main(){
  runApp(MyWidget());
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Fruit',
      home:  const MyFruit01(),
    );
  }
}
//데이터모델
class Fruit {
  final String name;
  final String price;
  Fruit(this.name, this.price);
}

class MyFruit01 extends StatefulWidget {
  const MyFruit01({super.key});

  @override
  State<MyFruit01> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyFruit01> {
  //1. 어댑터에 넣을 데이터
  final List<Fruit> _fruits = [
    Fruit('사과', '3,000d원'),
    Fruit('수박', '25,000d원'),
    Fruit('포도', '7,000d원'),
  ];
  //데이터 추가 (notifyDataSetChanged(안드로이드(자바,코틀린) 대신 setState 사용))
  void _addFruit(){
    setState(() {
      _fruits.add(Fruit('딸기 ${_fruits.length+1}','12,000원'));
    });
  }
  //itemBuilder
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title : const Text('ListView itemBuilder - Fruit')),
      body: ListView.builder(
        //1. 개수
          itemCount: _fruits.length ,
          //2. 화면에 보일 각 항목 생성하고 데이터 바인딩
          itemBuilder: (BuildContext context, int index){
            final item = _fruits[index] ; //현재 index의 데이터
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index+1}'),),
                title: Text(item.name, style: const TextStyle(fontWeight:FontWeight.bold)),
                subtitle: Text(item.price),
                trailing: IconButton(
                    onPressed: (){
                      setState(() {
                        _fruits.removeAt(index); // 삭제후 자동 UI갱신
                      });
                    },
                    icon: const Icon(Icons.delete, color:Colors.red)), //삭제아이콘
              ),
            );
          }
      ),
      floatingActionButton:  FloatingActionButton(
        onPressed: _addFruit,
        child: const Icon(Icons.add),
      ),
    );
  }
}