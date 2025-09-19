import 'package:dio/dio.dart';
import '../../../../commons/constants/api_endpoints.dart';
import '../../../../commons/constants/enums.dart';
import '../../../../commons/utils/error_handler.dart';
import '../../../../commons/utils/services/dio_client.dart';
import '../models/login_model.dart';
import '../models/login_response_model.dart';

class LoginDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  LoginDatasource(
    this._dioClient,
    this._errorHandler,
  );

  // Method to handle login with email and password
  Future<LoginResponseModel> loginWithEmailAndPassword(
      String email, String password, bool rememberMe) async {
    final url = ApiEndpoints.login.path;

    try {
      final response = await _dioClient.dio.post(url, data: {
        'email': email,
        'password': password,
        'rememberMe': rememberMe,
        'deviceInfo': 'Frovo Mobile App',
      });

      if (response.data["success"] == true &&
          response.data['data'] != null &&
          response.statusCode == 200) {
        return LoginResponseModel.fromJson(response.data);
      } else {
        throw CustomException(message: response.data['message'] ?? 'Login failed');
      }
    } on DioException catch (e) {
      print('DioException in loginWithEmailAndPassword: ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print('Error in loginWithEmailAndPassword: ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  // Method to handle logout
  Future<bool> logout() async {
    final url = "ApiEndpoints.logout.path";

    try {
      final response = await _dioClient.dio.post(url);

      if (response.statusCode == 200 && response.data['success'] == true) {
        return true;
      } else {
        return false; // Don't throw for logout failures
      }
    } on DioException catch (e) {
      print('DioException in logout: ${e.toString()}');
      _errorHandler.handleNetworkError(e);
      return false; // Don't throw for logout failures
    } catch (e) {
      print('Error in logout: ${e.toString()}');
      _errorHandler.handleGenericError(e);
      return false; // Don't throw for logout failures
    }
  }

  // Method to refresh token
  Future<LoginResponseModel?> refreshToken() async {
    final url = "ApiEndpoints.refreshToken.path";

    try {
      final response = await _dioClient.dio.post(url);

      if (response.data["success"] == true &&
          response.data['data'] != null &&
          response.statusCode == 200) {
        return LoginResponseModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      print('DioException in refreshToken: ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print('Error in refreshToken: ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  // Method to get user profile
  Future<Map<String, dynamic>> getUserProfile() async {
    final url = "ApiEndpoints.getUserProfile.path";

    try {
      final response = await _dioClient.dio.get(url);

      if (response.data["success"] == true &&
          response.data['data'] != null &&
          response.statusCode == 200) {
        return response.data['data'] as Map<String, dynamic>;
      } else {
        throw CustomException(message: response.data['message'] ?? 'Failed to get user profile');
      }
    } on DioException catch (e) {
      print('DioException in getUserProfile: ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print('Error in getUserProfile: ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  // Method to handle forgot password
  Future<bool> forgotPassword(String email) async {
    try {
      final url = ApiEndpoints.login.path; // Using login endpoint as placeholder
      
      final response = await _dioClient.dio.post(url, data: {
        'email': email,
        'action': 'forgotPassword',
      });

      if (response.data["success"] == true && response.statusCode == 200) {
        return response.data['data'] as bool? ?? false;
      } else {
        throw CustomException(message: response.data['message'] ?? 'Failed to send reset password email');
      }
    } on DioException catch (e) {
      print('DioException in forgotPassword: ${e.toString()}');
      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print('Error in forgotPassword: ${e.toString()}');
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }
}