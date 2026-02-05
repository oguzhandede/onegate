import 'package:flutter_test/flutter_test.dart';
import 'package:onegate/core/utils/validators.dart';

void main() {
  group('Validators Tests', () {
    group('isValidUrl', () {
      test('should return true for valid HTTP URL', () {
        expect(Validators.isValidUrl('http://example.com'), true);
      });

      test('should return true for valid HTTPS URL', () {
        expect(Validators.isValidUrl('https://example.com'), true);
      });

      test('should return true for URL with www', () {
        expect(Validators.isValidUrl('https://www.example.com'), true);
      });

      test('should return true for URL with path', () {
        expect(Validators.isValidUrl('https://example.com/path'), true);
      });

      test('should return true for URL with query', () {
        expect(Validators.isValidUrl('https://example.com?query=value'), true);
      });

      test('should return false for URL without scheme', () {
        expect(Validators.isValidUrl('example.com'), false);
      });

      test('should return false for URL with invalid scheme', () {
        expect(Validators.isValidUrl('ftp://example.com'), false);
      });

      test('should return false for empty string', () {
        expect(Validators.isValidUrl(''), false);
      });

      test('should return false for invalid domain', () {
        expect(Validators.isValidUrl('https://invalid'), false);
      });

      test('should return false for malformed URL', () {
        expect(Validators.isValidUrl('https://'), false);
      });
    });

    group('validateAppName', () {
      test('should return null for valid name', () {
        expect(Validators.validateAppName('Instagram'), null);
      });

      test('should return error for empty name', () {
        expect(Validators.validateAppName(''), isNotNull);
      });

      test('should return error for null name', () {
        expect(Validators.validateAppName(null), isNotNull);
      });

      test('should return error for name with only spaces', () {
        expect(Validators.validateAppName('   '), isNotNull);
      });

      test('should return error for name too short', () {
        expect(Validators.validateAppName('A'), isNotNull);
      });

      test('should return error for name too long', () {
        final longName = 'A' * 51;
        expect(Validators.validateAppName(longName), isNotNull);
      });

      test('should return null for name at minimum length', () {
        expect(Validators.validateAppName('AB'), null);
      });

      test('should return null for name at maximum length', () {
        final maxName = 'A' * 50;
        expect(Validators.validateAppName(maxName), null);
      });
    });

    group('validateAppUrl', () {
      test('should return null for valid URL', () {
        expect(Validators.validateAppUrl('https://example.com'), null);
      });

      test('should return error for empty URL', () {
        expect(Validators.validateAppUrl(''), isNotNull);
      });

      test('should return error for null URL', () {
        expect(Validators.validateAppUrl(null), isNotNull);
      });

      test('should return error for invalid URL', () {
        expect(Validators.validateAppUrl('not a url'), isNotNull);
      });

      test('should return error for URL without scheme', () {
        expect(Validators.validateAppUrl('example.com'), isNotNull);
      });
    });

    group('sanitizeInput', () {
      test('should sanitize HTML tags', () {
        final input = '<script>alert("XSS")</script>';
        final sanitized = Validators.sanitizeInput(input);
        expect(sanitized, '&lt;script&gt;alert(&quot;XSS&quot;)&lt;&#x2F;script&gt;');
      });

      test('should sanitize quotes', () {
        final input = 'Hello "World"';
        final sanitized = Validators.sanitizeInput(input);
        expect(sanitized, 'Hello &quot;World&quot;');
      });

      test('should sanitize single quotes', () {
        final input = "It's a test";
        final sanitized = Validators.sanitizeInput(input);
        expect(sanitized, 'It&#x27;s a test');
      });

      test('should not modify safe input', () {
        final input = 'Hello World 123';
        final sanitized = Validators.sanitizeInput(input);
        expect(sanitized, input);
      });
    });

    group('isValidEmoji', () {
      test('should return true for valid emoji', () {
        expect(Validators.isValidEmoji('😀'), true);
        expect(Validators.isValidEmoji('🚀'), true);
        expect(Validators.isValidEmoji('⭐'), true);
      });

      test('should return false for empty string', () {
        expect(Validators.isValidEmoji(''), false);
      });

      test('should return false for regular text', () {
        expect(Validators.isValidEmoji('A'), false);
        expect(Validators.isValidEmoji('abc'), false);
      });
    });
  });
}
