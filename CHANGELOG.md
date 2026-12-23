## 4.0.3

- fix: foreground notifications of other plugins (e.g. flutter_local_notifications) are shown on iOS again, 4.0.2 suppressed them

## 4.0.2

- fix: getToken on iOS fails with `apns_timeout` instead of waiting forever when APNs does not answer
- fix: keep a token that arrives before `setListeners` and ignore nil tokens
- fix: answer `requestPermission` on the main thread and call the `willPresent` completion handler

## 4.0.1

- fix: getToken on iOS waits for the APNs token instead of failing with FCM error 505

## 4.0.0

- chore: update example app
- chore(BREAKING): update firebase_core dependency
- breaking: min. Android SDK set to 24
- fix: align podspec iOS deployment target with the iOS 15 minimum

## 3.0.0

- fix: onNewToken on iOS is not working at all and getToken should return null (Christian Kußowski)

## 2.0.0

- breaking: Updates minimum supported SDK version to Flutter 3.44/Dart 3.12.
- breaking: Migrates to built-in Kotlin

## 1.1.0

- breaking: min. iOS version set to iOS 15 (Emre Yurtseven)
- feat: support Swift Package Manager (SPM) (Emre Yurtseven)
- chore: update example project and README.md (Emre Yurtseven)

## 1.0.2

- fix: Do not send non fcm notifications through onMessage on iOS (Christian Kußowski)

## 1.0.1

- fix: Follow up correctly forward iOS notification to app (Christian Kußowski)

## 1.0.0

- feat: Implement foreground message forwarding on iOS (Christian Kußowski)
- refactor: (BREAKING) Make Flutter side type safe and remove dynamics (Christian Kußowski)

## 0.2.0

- Upgrade kotlin version and dependencies

## 0.1.0

- Initial release
