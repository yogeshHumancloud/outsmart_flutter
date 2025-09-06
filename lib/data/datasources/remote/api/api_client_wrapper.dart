import 'package:dio/dio.dart';
import '../generated/client/api_client.dart';
import '../../../../core/network/api_client.dart';

/// Wrapper around the generated API client to integrate with existing infrastructure
class ApiClientWrapper {
  final GeneratedApiClient _generatedClient;
  final ApiClient _coreClient;

  ApiClientWrapper({
    required GeneratedApiClient generatedClient,
    required ApiClient coreClient,
  }) : _generatedClient = generatedClient,
       _coreClient = coreClient;

  /// Get the generated Dio client
  Dio get generatedDio => _generatedClient.dio;

  /// Get the core Dio client
  Dio get coreDio => _coreClient.dio;

  /// Update authentication token for both clients
  void updateAuthToken(String? token) {
    _coreClient.updateAuthToken(token);
    _generatedClient.updateHeaders({
      if (token != null) 'Authorization': 'Bearer $token',
    });
  }

  /// Switch between environments
  void updateEnvironment(String baseUrl) {
    _generatedClient.updateBaseUrl(baseUrl);
    _coreClient.updateBaseUrl(baseUrl);
  }

  /// Clean up resources
  void dispose() {
    _generatedClient.dispose();
    // Note: Don't dispose core client as it might be used elsewhere
  }
}
