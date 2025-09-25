# todolist
이 프로젝트는 Flutter를 사용해 간단한 To Do List 웹을 구현한 프로젝트입니다. 

사용자는 다음과 같은 기능들을 사용할 수 있습니다.
- To Do List 보기
- 추가
- 삭제
- 완료한 To Do 완료 상태로 바꾸기
- To Do List 검색하기

## 빌드 및 실행 방법
사전 요구 사항:
- Flutter SDK 설치
- IDE 및 extension 설치 ( Vs Code 또는 Android Studio )

실행 방법:
1. 종속성 설치
  flutter pub get
2. 실행
  flutter run -d chrome

## 파일 구조

lib/
|
├── constants/
│   └── colors.dart         # 앱에서 사용하는 색상 값 정의
|
├── model/
│   └── todo.dart           # ToDo 항목의 데이터 모델 정의
|
├── providers/
│   └── todo_provider.dart  # Riverpod 상태 관리를 위한 Provider 정의
|
├── screens/
│   └── home.dart           # 메인 화면 UI 및 로직
|
├── widgets/
│   └── todo_item.dart      # 개별 ToDo 항목을 표시하는 위젯
|
└── main.dart               # 앱의 시작점

## Riverpod 사용 ( 상태 관리 )
앱의 시작점인 main.dart의 Myapp 위젯을 ProviderScope로 감싸서 Riverpod를 앱의 전체에 적용했다.
provider는 providers/todo_provider.dart 에 모아서 관리했다.
사용 provider는 다음과 같다.

1. todosProvider - StateNotifierProvider<TodosNotifier, List<ToDo>>
- List<ToDo>전체를 관리하며 ToDo 추가, 제거, 완료 상태 변경의 메소드를 사용해 상태변경을 한다.
2. searchKeywordProvider - StateProvider<String>
- 사용자 검색어를 실시간 업데이트
3. isAddingTaskProvider - StateProvider<bool>
- 추가 입력칸에 입력창 상태 확인, true일 경우 TextField표현, false일 경우 버튼 표시
4. filteredTodosProvider - Provider<List<ToDo>>
- todosProvider랑 searchKeywordProvider의 상태를 조합해 필터링


## 구현 위젯
Home : 메인 화면이며 다음과 같은 것을 포함한다.
- ToDo List
- 새 항목 추가
- 검색
ComsumerWidget으로 구현되어 Riverpod의 provider 상태 변화를 감지하고 업데이트한다.

ToDoItem : todo_item.dart에 있으며 각 ToDo항목을 표시하는 역할이다. StatelessWidget으로 구현했으며 완료 상태, 삭제 기능이 가능하다.

## 화면 구성 요소
Custom AppBar : 기존 appbar를 사용하려다 디자인적 통일성이 맞지 않아 직접 구현했다.
Header : 사용자에게 환영인사와 함께 남은 할 일 목록 수를 말한다.
Search Bar : 검색
AddTaskSection : 할 일 추가 버튼이다. 상태에 따라 입력 필드가 토글된다.

