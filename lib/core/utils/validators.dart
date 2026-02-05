/// Enhanced URL and input validators
class Validators {
  /// Validate URL format
  static bool isValidUrl(String url) {
    if (url.isEmpty) return false;
    
    try {
      final uri = Uri.tryParse(url);
      if (uri == null) return false;
      
      // Must have a scheme (http or https)
      if (!uri.hasScheme) return false;
      if (uri.scheme != 'http' && uri.scheme != 'https') return false;
      
      // Must have a host
      if (!uri.hasAuthority || uri.host.isEmpty) return false;
      
      // Host validation (basic)
      if (!_isValidHost(uri.host)) return false;
      
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Validate host format
  static bool _isValidHost(String host) {
    // Remove www. if present
    final cleanHost = host.replaceFirst('www.', '');
    
    // Must have at least one dot
    if (!cleanHost.contains('.')) return false;
    
    // Simple regex for domain validation
    final domainRegex = RegExp(
      r'^[a-zA-Z0-9][a-zA-Z0-9-]{0,61}[a-zA-Z0-9]?\.[a-zA-Z]{2,}$',
    );
    
    return domainRegex.hasMatch(cleanHost);
  }

  /// Validate app name
  static String? validateAppName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Uygulama adı boş olamaz';
    }
    
    if (name.length < 2) {
      return 'Uygulama adı en az 2 karakter olmalı';
    }
    
    if (name.length > 50) {
      return 'Uygulama adı en fazla 50 karakter olabilir';
    }
    
    return null;
  }

  /// Validate app URL
  static String? validateAppUrl(String? url) {
    if (url == null || url.trim().isEmpty) {
      return 'URL boş olamaz';
    }
    
    if (!isValidUrl(url)) {
      return 'Geçerli bir URL girin (örn: https://example.com)';
    }
    
    return null;
  }

  /// Sanitize input to prevent XSS
  static String sanitizeInput(String input) {
    return input
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#x27;')
        .replaceAll('/', '&#x2F;');
  }

  /// Validate emoji (for icon field)
  static bool isValidEmoji(String emoji) {
    if (emoji.isEmpty) return false;
    
    // Check if string contains emoji characters
    final emojiRegex = RegExp(
      r'[\u{1F600}-\u{1F64F}]|[\u{1F300}-\u{1F5FF}]|[\u{1F680}-\u{1F6FF}]|[\u{2600}-\u{26FF}]|[\u{2700}-\u{27BF}]',
      unicode: true,
    );
    
    return emojiRegex.hasMatch(emoji);
  }
}
