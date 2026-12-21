import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fcm_shared_isolate/fcm_shared_isolate.dart';

void main() {
  const channel = MethodChannel('fcm_shared_isolate');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          return '42';
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('create', () {
    FcmSharedIsolate();
  });
  Future<void> sendToken(String? token) => TestDefaultBinaryMessengerBinding
      .instance
      .defaultBinaryMessenger
      .handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('token', token),
        ),
        (_) {},
      );

  test('delivers a token that arrived before setListeners', () async {
    final fcm = FcmSharedIsolate();
    await sendToken('early');

    final tokens = <String>[];
    fcm.setListeners(onNewToken: tokens.add);
    await sendToken('late');

    expect(tokens, ['early', 'late']);
  });

  test('ignores a null token', () async {
    final tokens = <String>[];
    FcmSharedIsolate().setListeners(onNewToken: tokens.add);
    await sendToken(null);

    expect(tokens, isEmpty);
  });
}
