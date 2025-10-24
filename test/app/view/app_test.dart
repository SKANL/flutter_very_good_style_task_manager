import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:v2_smart_task_manager/app/app.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/pages/task_list_page.dart';

class MockTasksRepository extends Mock implements TasksRepository {}

void main() {
  group('App', () {
    testWidgets('renders TaskListPage', (tester) async {
  final repository = MockTasksRepository();
  // Using a closure here to configure the mocktail stub. A tearoff is
  // not applicable because we need to provide a specific return value for
  // this test. Documenting and ignoring the lint in this spot makes the
  // intent explicit.
  // ignore: unnecessary_lambdas
  when(() => repository.getAllTasks()).thenAnswer((_) async => []);

      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const TaskListPage(),
          ),
        ],
      );

      await tester.pumpWidget(
        BlocProvider<TasksCubit>(
          create: (_) => TasksCubit(repository),
          child: App(router: router),
        ),
      );
      await tester.pump();
      expect(find.byType(TaskListPage), findsOneWidget);
    });
  });
}
