import 'package:get_it/get_it.dart';
import 'package:kanban_board/features/add_task/data/data_sources/add_task_local_datasource.dart';
import 'package:kanban_board/features/add_task/data/repositories/add_task_repository_impl.dart';
import 'package:kanban_board/features/add_task/domain/repositories/add_task_repository.dart';
import 'package:kanban_board/features/add_task/domain/use_cases/add_task_use_case.dart';
import 'package:kanban_board/features/add_task/presentation/bloc/add_task_bloc.dart';
import 'package:kanban_board/features/home/data/data_sources/home_local_data_source.dart';
import 'package:kanban_board/features/home/domain/repositories/home_repository.dart';
import 'package:kanban_board/features/home/domain/use_cases/home_use_case.dart';
import 'package:kanban_board/features/home/domain/use_cases/update_task_status_use_case.dart';
import 'package:kanban_board/features/home/presentation/bloc/home_bloc.dart';

import 'features/home/data/repositories/home_repositories_impl.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {

  _initAddTask();
  _initHome();

}

void _initAddTask() {

  // Data sources
  serviceLocator.registerLazySingleton<AddTaskLocalDataSource>(() => AddTaskLocalDataSourceImpl(),);

  // Repositories
  serviceLocator.registerLazySingleton<AddTaskRepository>(() => AddTaskRepositoryImpl(serviceLocator()),);

  // User cases
  serviceLocator.registerLazySingleton(() => AddTaskUseCase(serviceLocator()),);
  serviceLocator.registerLazySingleton(() => TaskBloc(addTaskUseCase: serviceLocator()),);
}

void _initHome() {

  // Data sources
  serviceLocator.registerLazySingleton<HomeLocalDataSource>(() => HomeLocalDataSourceImpl(),);

  // Repositories
  serviceLocator.registerLazySingleton<HomeRepository>(() => HomeRepositoriesImpl(serviceLocator()),);

  // User cases
  serviceLocator.registerLazySingleton(() => HomeUseCase(serviceLocator()),);
  serviceLocator.registerLazySingleton(() => UpdateTaskStatusUseCase(serviceLocator()),);
  serviceLocator.registerLazySingleton(() => HomeBloc(homeUseCase: serviceLocator(), updateTaskUseCase: serviceLocator()),);

}