import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/utils/cover_url_resolver.dart';

void main() {
  const base = 'https://hoomi-backend.kinan.me';

  test('returns empty string for null', () {
    expect(resolveCoverUrl(null, baseUrl: base), '');
  });

  test('returns empty string for empty string', () {
    expect(resolveCoverUrl('', baseUrl: base), '');
  });

  test('returns absolute https URL unchanged', () {
    const url = 'https://cdn.example.com/img.jpg';
    expect(resolveCoverUrl(url, baseUrl: base), url);
  });

  test('returns absolute http URL unchanged', () {
    const url = 'http://cdn.example.com/img.jpg';
    expect(resolveCoverUrl(url, baseUrl: base), url);
  });

  test('prepends baseUrl to relative path starting with /', () {
    expect(
      resolveCoverUrl('/uploads/recipes/1.jpg', baseUrl: base),
      '$base/uploads/recipes/1.jpg',
    );
  });

  test('prepends baseUrl + slash to relative path without leading slash', () {
    expect(
      resolveCoverUrl('uploads/recipes/1.jpg', baseUrl: base),
      '$base/uploads/recipes/1.jpg',
    );
  });

  test('returns relative path unchanged when baseUrl is empty', () {
    expect(resolveCoverUrl('uploads/foo.jpg', baseUrl: ''), 'uploads/foo.jpg');
  });
}
