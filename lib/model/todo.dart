class ToDo {
  String? id;
  String? todoText;
  bool isDone;

  ToDo({required this.id, required this.todoText, this.isDone = false});

  static List<ToDo> todoList() {
    return [
      ToDo(id: '01', todoText: 'LG커넥티드 - Flutter과제하기', isDone: true),
      ToDo(id: '02', todoText: '백준 DFS문제 풀기', isDone: true),
      ToDo(id: '03', todoText: '문제해결프로그래밍 코드 짜기'),
      ToDo(id: '04', todoText: '운동하기'),
      ToDo(id: '05', todoText: '자소서 작성하기'),
    ];
  }
}
