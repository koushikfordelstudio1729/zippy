import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/data/providers/common_providers.dart';
import '../../../../commons/utils/services/auth_notifier.dart';
import '../../data/datasources/login_datasource.dart';
import '../../data/repositories/login_repository_impl.dart';
import '../../domain/usecases/login_usecase.dart';
import '../viewmodels/login_state.dart';
import '../viewmodels/login_viewmodel.dart';

// Data Source Provider
final loginDataSourceProvider = Provider((ref) {
  final errorHandler = ref.watch(errorHandlerProvider);
  final dioClient = ref.watch(dioClientProvider);
  return LoginDatasource(dioClient, errorHandler);
});

// Repository Provider
final loginRepositoryProvider = Provider((ref) {
  return LoginRepositoryImpl(
    ref.watch(loginDataSourceProvider),
  );
});

// Use Case Provider
final loginUseCaseProvider = Provider((ref) {
  return LoginUseCase(ref.watch(loginRepositoryProvider));
});

// View Model Provider
final loginViewModelProvider = StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final loginUseCase = ref.watch(loginUseCaseProvider);
  final authNotifier = ref.read(authProvider.notifier);
  
  return LoginViewModel(
    loginUseCase: loginUseCase,
    authNotifier: authNotifier,
  );
});