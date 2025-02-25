# riverpod_isar_demo

Flutter project was setup with the following libs

```
flutter pub add very_good_analysis

flutter pub add flutter_riverpod
flutter pub add riverpod_annotation
flutter pub add dev:riverpod_generator
flutter pub add dev:build_runner
flutter pub add dev:custom_lint
flutter pub add dev:riverpod_lint

flutter pub add go_router

flutter pub add freezed_annotation
flutter pub add dev:build_runner
flutter pub add dev:freezed
flutter pub add json_annotation
flutter pub add dev:json_serializable

flutter pub add path_provider
```

```
dependencies:
  isar: 3.1.0
  isar_flutter_libs: 3.1.0
dev_dependencies:
   flutter_test:
    sdk: flutter
  flutter_lints: any
  riverpod_generator: any
  build_runner: any
  custom_lint: any
  riverpod_lint: any 
  freezed: any
  json_serializable: any
  isar_generator: any
```
Remember to start the build runner for code generation of riverpod, isar and freezed

```
dart run build_runner watch
```

Tested with Windows and Android, API 34.

## ToDos
- add error handling everywhere
- add features to crud courses, to enroll in several courses, ...
- improve UX

## Known Issues
- The given code does not run in the web, as `Id id = Isar.autoIncrement;` generates too large integers.

## Further Reading
- [Isar](https://isar.dev/)