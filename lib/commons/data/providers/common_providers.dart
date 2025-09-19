import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/api_config.dart';
import '../../utils/error_handler.dart';
import '../../utils/services/centralized_local_storage_service.dart';
import '../../utils/services/dio_client.dart';
import '../../utils/services/notification_service.dart';
import '../datasources/centralized_datasource.dart';
import '../repositories/centralized_data_repository_impl.dart';

// Notification Service Provider
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

// Local Storage Service Provider
final centralizedLocalStorageProvider = Provider<CentralizedLocalStorageService>((ref) {
  return CentralizedLocalStorageService();
});

// API Config Provider
final apiConfigProvider = Provider<ApiConfig>((ref) {
  final localStorageService = ref.read(centralizedLocalStorageProvider);
  return ApiConfig(localStorageService);
});

// Error Handler Provider
final errorHandlerProvider = Provider<ErrorHandler>((ref) {
  final notificationService = ref.read(notificationServiceProvider);
  return ErrorHandler(notificationService: notificationService);
});

// Dio Client Provider
final dioClientProvider = Provider<DioClient>((ref) {
  final notificationService = ref.read(notificationServiceProvider);
  final apiConfig = ref.read(apiConfigProvider);
  return DioClient(ref, notificationService, apiConfig);
});

// Centralized DataSource Provider
final centralizedDataSourceProvider = Provider<CentralizedDatasource>((ref) {
  final dioClient = ref.read(dioClientProvider);
  final errorHandler = ref.read(errorHandlerProvider);
  return CentralizedDatasource(
    dioClient: dioClient,
    errorHandler: errorHandler,
  );
});

// Centralized Data Repository Provider
final centralizedDataRepositoryProvider = Provider<CentralizedDataRepositoryImpl>((ref) {
  final datasource = ref.read(centralizedDataSourceProvider);
  final localStorageService = ref.read(centralizedLocalStorageProvider);
  return CentralizedDataRepositoryImpl(
    datasource: datasource,
    localStorageService: localStorageService,
  );
});