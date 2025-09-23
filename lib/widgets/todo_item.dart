import 'package:flutter/material.dart';

import '../model/todo.dart';
import '../constants/colors.dart';

class ToDoItem extends StatelessWidget {
  final ToDo todo;
  final onToDoChanged;
  final onDeleteItem;

  const ToDoItem({
    Key? key,
    required this.todo,
    required this.onToDoChanged,
    required this.onDeleteItem,
  }) : super(key: key);

  // ... (기존 코드는 그대로 둡니다)

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        onTap: () {
          onToDoChanged(todo);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: GestureDetector(
          onTap: () {
            onToDoChanged(todo);
          },
          child: Icon(
            todo.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: tdBlue,
          ),
        ),
        title: Text(
          todo.todoText!,
          style: TextStyle(
            fontSize: 16,
            color: tdBlack,
            decoration: todo.isDone ? TextDecoration.lineThrough : null,
            decorationColor: tdGrey,
          ),
        ),
        trailing: IconButton(
          color: tdRed,
          iconSize: 22,
          icon: const Icon(Icons.delete_outline),
          onPressed: () {
            onDeleteItem(todo.id);
          },
        ),
      ),
    );
  }

  // ... (기존 코드는 그대로 둡니다)
}
