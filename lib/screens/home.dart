import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/todo_provider.dart';
import '../model/todo.dart';
import '../constants/colors.dart';
import '../widgets/todo_item.dart';

class Home extends ConsumerWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foundToDo = ref.watch(filteredTodosProvider);
    final todoController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCustomAppBar(),
                const SizedBox(height: 30),
                _buildHeader(ref),
                const SizedBox(height: 20),
                _buildAddTaskSection(ref, todoController),
                const SizedBox(height: 20),
                for (ToDo todo in foundToDo.reversed)
                  ToDoItem(
                    todo: todo,
                    onToDoChanged: (todo) =>
                        ref.read(todosProvider.notifier).toggleTodoStatus(todo),
                    onDeleteItem: (id) =>
                        ref.read(todosProvider.notifier).removeTodo(id),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildCustomAppBar() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: const [
          Icon(Icons.check_box, color: tdBlue, size: 30),
          SizedBox(width: 10),
          Text(
            'ToDaily',
            style: TextStyle(
              color: tdBlack,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      SizedBox(
        height: 40,
        width: 40,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset('assets/images/avatar.jpeg'),
        ),
      ),
    ],
  );
}

Widget _buildHeader(WidgetRef ref) {
  final allTodos = ref.watch(todosProvider);
  final remaining = allTodos.where((item) => item.isDone == false).length;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome, Soo',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: tdBlack,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            remaining == 0
                ? 'All tasks are done!'
                : "You've got $remaining tasks to do.",
            style: const TextStyle(fontSize: 16, color: tdGrey),
          ),
        ],
      ),
      // 검색창이 Row 안에서 적절한 너비를 갖도록 SizedBox로 감싸기
      SizedBox(width: 250, child: searchBox(ref)),
    ],
  );
}

Widget searchBox(WidgetRef ref) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    decoration: BoxDecoration(
      color: tdBGColor, // 검색창 배경은 흰색으로
      borderRadius: BorderRadius.circular(20),
    ),
    child: TextField(
      onChanged: (value) =>
          ref.read(searchKeywordProvider.notifier).state = value,
      //textAlignVertical: TextAlignVertical.center,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.all(0),
        prefixIcon: Icon(Icons.search, color: tdBlack, size: 20),
        prefixIconConstraints: BoxConstraints(maxHeight: 20, minWidth: 25),
        border: InputBorder.none,
        hintText: 'Search',
        hintStyle: TextStyle(color: tdGrey),
      ),
    ),
  );
}

Widget _buildAddTaskSection(WidgetRef ref, TextEditingController controller) {
  // isAddingTaskProvider의 상태를 구독하여 UI를 변경합니다.
  final isAdding = ref.watch(isAddingTaskProvider);

  // isAdding이 true이면 TextField를, false이면 TextButton을 보여줍니다.
  if (isAdding) {
    // | 커서가 보이는 입력창 상태
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: tdBGColor, // 배경색
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        autofocus: true, // 자동으로 키보드 포커스
        decoration: const InputDecoration(
          hintText: 'Add a new task...',
          border: InputBorder.none,
        ),
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            ref.read(todosProvider.notifier).addTodo(value);
            controller.clear();
          }
          // 할 일 추가 후 버튼 상태로 되돌림
          ref.read(isAddingTaskProvider.notifier).state = false;
        },
      ),
    );
  } else {
    // + 아이콘이 보이는 버튼 상태
    return TextButton.icon(
      icon: const Icon(Icons.add, color: tdGrey),
      label: const Text(
        'Add a new task...',
        style: TextStyle(color: tdGrey, fontSize: 16),
      ),
      onPressed: () {
        // 버튼을 누르면 입력창 상태로 변경
        ref.read(isAddingTaskProvider.notifier).state = true;
      },
      style: TextButton.styleFrom(
        padding: const EdgeInsets.all(16),
        alignment: Alignment.centerLeft,
        // 1. 버튼의 배경색을 tdBGColor로 고정합니다.
        backgroundColor: tdBGColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
