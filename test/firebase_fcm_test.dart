import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_fcm/firebase_fcm.dart';

void main() {
  test('sendFcmNotification function is defined', () {
    expect(sendFcmNotification, isNotNull);
  });

  test('sendFcmNotification throws exception with empty credentials Map', () {
    expect(
      () => sendFcmNotification(serviceAccountJson: {}),
      throwsA(isA<ArgumentError>()),
    );
  });
}
