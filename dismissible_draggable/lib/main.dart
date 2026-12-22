import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: DismissDrag()));
}

class DismissDrag extends StatefulWidget {
  const DismissDrag({super.key});

  @override
  State<DismissDrag> createState() => _DismissDragState();
}

class _DismissDragState extends State<DismissDrag> {
  List<String> items = ['항목 1', '항목 2', '항목 3', '항목 4', '항목 5'];
  int total = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dismissible, Draggable')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Dismissible(
                  key: ValueKey(item),
                  direction: DismissDirection.endToStart,
                  background: Container(color: Colors.red),
                  onDismissed: (direction) {
                    setState(() {
                      items.remove(item);
                    });
                  },
                  child: ListTile(title: Text(item)),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Draggable<int>(
                data: 10,
                feedback: Container(
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                ),
                childWhenDragging: Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey,
                ),
                child: Container(width: 100, height: 100, color: Colors.blue),
              ),
              DragTarget<int>(
                onAcceptWithDetails: (details) {
                  setState(() {
                    total += details.data;
                  });
                },
                builder: (context, candidateData, rejectedData) {
                  return Container(
                    width: 150,
                    height: 150,
                    color: candidateData.isEmpty ? Colors.amber : Colors.green,
                    child: Center(child: Text('합계 $total')),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}