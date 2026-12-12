import 'package:flutter_test/flutter_test.dart';
import 'package:mornye/models/settings.dart';
import 'package:mornye/services/media_kind.dart';

void main() {
  test('only songs and audiobooks can show lyrics', () {
    expect(MediaKind.song.canShowLyrics, isTrue);
    expect(MediaKind.book.canShowLyrics, isTrue);
    expect(MediaKind.episode.canShowLyrics, isFalse);
    expect(MediaKind.radio.canShowLyrics, isFalse);
  });

  test('lyrics appearance scales default to the current look', () {
    final settings = AppSettings.fromJson({});
    expect(settings.lyricsTextScale, 1);
    expect(settings.lyricsLineHeightScale, 1);
    expect(settings.lyricsHorizontalPaddingScale, 1);
    expect(settings.lyricsLineGapScale, 1);
    expect(const AppSettings().lyricsTextScale, 1);
  });

  test('lyrics appearance scales round-trip within their ranges', () {
    final settings = AppSettings.fromJson({
      'lyricsTextScale': 1.5,
      'lyricsLineHeightScale': 1.2,
      'lyricsHorizontalPaddingScale': 0.5,
      'lyricsLineGapScale': 1.5,
    });
    expect(settings.lyricsTextScale, 1.5);
    expect(settings.lyricsLineHeightScale, 1.2);
    expect(settings.lyricsHorizontalPaddingScale, 0.5);
    expect(settings.lyricsLineGapScale, 1.5);

    final restored = AppSettings.fromJson(settings.toJson());
    expect(restored.lyricsTextScale, 1.5);
    expect(restored.lyricsLineHeightScale, 1.2);
    expect(restored.lyricsHorizontalPaddingScale, 0.5);
    expect(restored.lyricsLineGapScale, 1.5);
  });

  test('lyrics appearance scales clamp out-of-range and invalid values', () {
    final clamped = AppSettings.fromJson({
      'lyricsTextScale': 9,
      'lyricsLineHeightScale': 0.1,
      'lyricsHorizontalPaddingScale': -1,
      'lyricsLineGapScale': 9,
    });
    expect(clamped.lyricsTextScale, 2);
    expect(clamped.lyricsLineHeightScale, 0.8);
    expect(clamped.lyricsHorizontalPaddingScale, 0);
    expect(clamped.lyricsLineGapScale, 2);

    final invalid = AppSettings.fromJson({
      'lyricsTextScale': double.nan,
      'lyricsLineHeightScale': '',
      'lyricsHorizontalPaddingScale': double.infinity,
      'lyricsLineGapScale': null,
    });
    expect(invalid.lyricsTextScale, 1);
    expect(invalid.lyricsLineHeightScale, 1);
    expect(invalid.lyricsHorizontalPaddingScale, 1);
    expect(invalid.lyricsLineGapScale, 1);
  });
}
