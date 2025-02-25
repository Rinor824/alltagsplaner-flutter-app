# riverpod_supabase_demo

Flutter project was setup with the following libs

```
flutter pub add very_good_analysis

flutter pub add supabase_flutter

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
```
Remember to configure Android and iOS to access the internet, 
see [networking](https://docs.flutter.dev/data-and-backend/networking).

## Start Application
Create your own supabase project with the following tables.
- course: id: int8, primary; name: varchar;
- student: id: int8, primary; name: varchar; description: varchar 
- student_course: student_id: fk cascading; course_id: fk cascading; primary key is combined by both;

Currently, authentication is ignored, i.e. Authentication->Policies Row Level Security is disabled for each table and hence everyone may read/write rows.

To demonstrate realtime, I activated realtime on the table student_course. And to show another usage of realtime, I activated realtime on the table course too.

Put your url and anonKey into constants/api.dart.

## ToDos
- add error handling everywhere
- add features to crud courses, to enroll in several courses, ...
- improve UX

## Further Reading
- [supabase_flutter](https://pub.dev/packages/supabase_flutter)
- [Querying Joins and Nested tables](https://supabase.com/docs/guides/database/joins-and-nesting?queryGroups=language&language=dart&queryGroups=output-format&output-format=table)
- [Build a User Management App with Flutter](https://supabase.com/docs/guides/getting-started/tutorials/with-flutter)
- [fetch, insert, ... data](https://supabase.com/docs/reference/dart/select)
- 📹 [Supabase & Riverpod Mini course | Build a Realtime Photo Sharing App](https://www.youtube.com/watch?v=510QYduXBXc) -- step by step video with authenticated users and source code