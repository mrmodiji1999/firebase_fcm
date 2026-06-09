# Changelog

## 0.0.2

* Updated active repository link configuration in pubspec.yaml.

## 0.0.1

* Initial release of the `firebase_fcm` package.
* Added support for Firebase Cloud Messaging (FCM) v1 API notification sending.
* Automatic OAuth2 token exchange using Google Cloud Service Account JSON credentials.
* Support for target device token delivery and topic path broadcasting.
* Proper resource cleanup of `AuthClient` via try-finally blocks to avoid HTTP connection leaks.
* Input validation rules to ensure safe function parameters at runtime.
* Comprehensive example application featuring an interactive visual dashboard.
