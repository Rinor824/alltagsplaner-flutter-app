# riverpod_sembast_demo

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

flutter pub add sembast
flutter pub add sembast_web
```

In contrast to Isar, Sembast has no code generation and also no collection support.
Therefore, we can not define a "fixed" relation between courses and students in the database. We can only store the student ids in the course object and the course ids in the student object. This is not a problem for the demo, but it is a limitation of Sembast, because we have to manage the relations in the business logic. It is a common problem in NoSQL databases.

Remember to start the build runner for code generation of riverpod and freezed

```
dart run build_runner watch
```

Tested with Mac, IOS and Chrome (Web).

## ToDos

- add error handling everywhere
- add features to crud courses, to enroll in several courses, ...
- improve UX

## Known Issues

- `Dirty` relation between students and courses (via student ids in course object and course ids in student object)

## Further Reading

- [Sembast](https://pub.dev/packages/sembast)
