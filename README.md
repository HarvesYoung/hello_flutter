# hello_flutter

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


### How to generate a native splash
> 1. create a `navtive_splash.yaml`file below the root folder
```yaml
flutter_native_splash:
  android: true
  ios: true
  web: false

  color: "#d4e4ed"
```
> execute the command below
```shell
dart run flutter_native_splash:create --path=native_splash.yaml
```