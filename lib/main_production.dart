import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:v2_smart_task_manager/app/app.dart';
import 'package:v2_smart_task_manager/app/router/app_router.dart';
import 'package:v2_smart_task_manager/bootstrap.dart';
import 'package:v2_smart_task_manager/core/network/dio_client.dart';
import 'package:v2_smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:v2_smart_task_manager/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:v2_smart_task_manager/features/tasks/presentation/cubit/tasks_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Production environment - using JSONPlaceholder API
  // (replace with real production API)
  final dioClient = DioClient(
    baseUrl: 'https://jsonplaceholder.typicode.com',
  );

  await bootstrap(() {
    // Create dependencies
    final remoteDataSource = TasksRemoteDataSource(dioClient);
    final repository = TasksRepositoryImpl(remoteDataSource);
    final tasksCubit = TasksCubit(repository);

    // Create router
    final router = AppRouter.createRouter();

    return BlocProvider<TasksCubit>(
      create: (_) => tasksCubit,
      child: App(router: router),
    );
  });
}
