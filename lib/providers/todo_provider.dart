import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/todo.dart';

class TodosNotifier extends StateNotifier<List<ToDo>> {
  TodosNotifier() : super(ToDo.todoList());

  void addTodo(String todoText) {
    state = [
      ...state,
      ToDo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        todoText: todoText,
      ),
    ];
  }

  void removeTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  void toggleTodoStatus(ToDo targetTodo) {
    state = [
      for (final todo in state)
        if (todo.id == targetTodo.id)
          ToDo(id: todo.id, todoText: todo.todoText, isDone: !todo.isDone)
        else
          todo,
    ];
  }
}

final todosProvider = StateNotifierProvider<TodosNotifier, List<ToDo>>((ref) {
  return TodosNotifier();
});

final searchKeywordProvider = StateProvider<String>((ref) => '');

final filteredTodosProvider = Provider<List<ToDo>>((ref) {
  final allTodos = ref.watch(todosProvider);
  final keyword = ref.watch(searchKeywordProvider);

  if (keyword.isEmpty) {
    return allTodos;
  } else {
    return allTodos
        .where(
          (todo) =>
              todo.todoText!.toLowerCase().contains(keyword.toLowerCase()),
        )
        .toList();
  }
});

final isAddingTaskProvider = StateProvider<bool>((ref) => false);
