import 'package:flutter_test/flutter_test.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';
import 'package:led_panel/utils/share_handler.dart';

class TestShare extends SharePlatform {
  late ShareParams params;
  ShareResultStatus status = ShareResultStatus.success;
  @override
  Future<ShareResult> share(ShareParams params) async {
    this.params = params;
    return ShareResult('test', status);
  }
}

void main() {
  test('passes file and message to sharing and reports dismissal', () async {
    final original = SharePlatform.instance;
    final share = TestShare();
    SharePlatform.instance = share;
    addTearDown(() => SharePlatform.instance = original);
    final result = await ShareHandler.shareFilePath(
      'panel.png',
      text: 'Panel',
      subject: 'Preview',
    );
    expect(share.params.files!.single.path, 'panel.png');
    expect(share.params.text, 'Panel');
    expect(share.params.subject, 'Preview');
    expect(ShareHandler.isSuccess(result), isTrue);
    share.status = ShareResultStatus.dismissed;
    expect(
      ShareHandler.isSuccess(await ShareHandler.shareText('Hello')),
      isFalse,
    );
    expect(share.params.text, 'Hello');
  });
}
