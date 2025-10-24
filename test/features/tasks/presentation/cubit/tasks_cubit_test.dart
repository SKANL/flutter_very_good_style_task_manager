import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:v2_smart_task_manager/core/network/network_exceptions.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:v2_smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/cubit/tasks_cubit.dart';

class MockTasksRepository extends Mock implements TasksRepository {}

void main() {
  group('TasksCubit', () {
    late TasksRepository repository;
    late TasksCubit cubit;

    setUp(() {
      repository = MockTasksRepository();
      cubit = TasksCubit(repository);
    });

    tearDown(() async {
      await cubit.close();
    });

    test('initial state is TasksState.initial()', () {
      expect(cubit.state, const TasksState.initial());
    });

    group('loadTasks', () {
      final tasks = [
        const Task(id: 1, title: 'Task 1', description: 'Description 1'),
        const Task(id: 2, title: 'Task 2', description: 'Description 2'),
      ];

      blocTest<TasksCubit, TasksState>(
        'emits [loading, loaded] when getAllTasks succeeds',
        build: () {
          when(() => repository.getAllTasks()).thenAnswer((_) async => tasks);
          return cubit;
        },
        act: (cubit) => cubit.loadTasks(),
        expect: () => [
          const TasksState.loading(),
          TasksState.loaded(tasks),
        ],
        verify: (_) {
          verify(() => repository.getAllTasks()).called(1);
        },
      );

      blocTest<TasksCubit, TasksState>(
        'emits [loading, error] when getAllTasks fails with NetworkException',
        build: () {
          when(() => repository.getAllTasks())
              .thenThrow(NetworkException('Connection error'));
          return cubit;
        },
        act: (cubit) => cubit.loadTasks(),
        expect: () => [
          const TasksState.loading(),
          const TasksState.error('Connection error'),
        ],
      );

      blocTest<TasksCubit, TasksState>(
        'emits [loading, error] when getAllTasks fails with '
        'generic error',
        build: () {
          when(() => repository.getAllTasks())
              .thenThrow(Exception('Unexpected error'));
          return cubit;
        },
        act: (cubit) => cubit.loadTasks(),
        expect: () => [
          const TasksState.loading(),
          const TasksState.error(
            'Unexpected error: Exception: Unexpected error',
          ),
        ],
      );
    });

    group('createTask', () {
      const task = Task(title: 'New Task', description: 'New Description');
      const createdTask = Task(
        id: 1,
        title: 'New Task',
        description: 'New Description',
      );

      setUpAll(() {
        registerFallbackValue(task);
      });

      blocTest<TasksCubit, TasksState>(
        'emits [creating, created] when createTask succeeds',
        build: () {
          when(() => repository.createTask(any()))
              .thenAnswer((_) async => createdTask);
          return cubit;
        },
        act: (cubit) => cubit.createTask('New Task', 'New Description'),
        expect: () => [
          const TasksState.creating(),
          const TasksState.created(createdTask),
        ],
        verify: (_) {
          verify(() => repository.createTask(any())).called(1);
        },
      );

      blocTest<TasksCubit, TasksState>(
        'emits [creating, error] when createTask fails',
        build: () {
          when(() => repository.createTask(any()))
              .thenThrow(NetworkException('Failed to create'));
          return cubit;
        },
        act: (cubit) => cubit.createTask('New Task', 'New Description'),
        expect: () => [
          const TasksState.creating(),
          const TasksState.error('Failed to create'),
        ],
      );

      test('returns created task on success', () async {
        when(() => repository.createTask(any()))
            .thenAnswer((_) async => createdTask);

        final result = await cubit.createTask('New Task', 'New Description');

        expect(result, createdTask);
      });

      test('returns null on failure', () async {
        when(() => repository.createTask(any()))
            .thenThrow(NetworkException('Failed to create'));

        final result = await cubit.createTask('New Task', 'New Description');

        expect(result, isNull);
      });
    });

    group('loadTaskDetails', () {
      const task = Task(
        id: 1,
        title: 'Task 1',
        description: 'Description 1',
      );

      blocTest<TasksCubit, TasksState>(
        'emits [loading, taskDetails] when getTaskDetails succeeds',
        build: () {
          when(() => repository.getTaskDetails(1))
              .thenAnswer((_) async => task);
          return cubit;
        },
        act: (cubit) => cubit.loadTaskDetails(1),
        expect: () => [
          const TasksState.loading(),
          const TasksState.taskDetails(task),
        ],
        verify: (_) {
          verify(() => repository.getTaskDetails(1)).called(1);
        },
      );

      blocTest<TasksCubit, TasksState>(
        'emits [loading, error] when getTaskDetails fails',
        build: () {
          when(() => repository.getTaskDetails(1))
              .thenThrow(NetworkException('Task not found'));
          return cubit;
        },
        act: (cubit) => cubit.loadTaskDetails(1),
        expect: () => [
          const TasksState.loading(),
          const TasksState.error('Task not found'),
        ],
      );
    });

    group('reset', () {
      blocTest<TasksCubit, TasksState>(
        'emits initial state when reset is called',
        build: () => cubit,
        seed: () => const TasksState.error('Some error'),
        act: (cubit) => cubit.reset(),
        expect: () => [const TasksState.initial()],
      );
    });
  });
}
