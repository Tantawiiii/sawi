import '../network/api_constants.dart';

class StorageUrlHelper {
  StorageUrlHelper._();

  /// Get the storage base URL
  /// Storage URL format: https://sawi-api.brandboost-eg.com/storage/{path}
  static String getStorageBaseUrl() {
    // Extract base URL without /api/v1/company
    final apiBaseUrl = ApiConstants.baseUrl;
    // Remove /api/v1/company from the end
    final baseUrl = apiBaseUrl.replaceAll('/api/v1/company', '');
    return '$baseUrl/storage';
  }

  /// Get full storage URL for images and documents
  /// @param storagePath - The path from API response (e.g., "mock_logos/logo1.png")
  /// @return Full URL (e.g., "https://sawi-api.brandboost-eg.com/storage/mock_logos/logo1.png")
  static String? getStorageUrl(String? storagePath) {
    if (storagePath == null || storagePath.isEmpty) return null;
    
    // Remove leading slash if present
    final cleanPath = storagePath.startsWith('/') 
        ? storagePath.substring(1) 
        : storagePath;
    
    final baseUrl = getStorageBaseUrl();
    return '$baseUrl/$cleanPath';
  }
}

