# Stateful Nested Navigation with GoRouter
Based on 
- https://github.com/bizz84/nested_navigation_examples/tree/main/examples/gorouter
- https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/stateful_shell_route.dart


## Transition
Here are some page transitions
```dart
pageBuilder: (context, state) {
    return CustomTransitionPage(
        key: state.pageKey,
        child: const DetailsScreen(label: 'B'),
        transitionsBuilder:
            (context, animation, secondaryAnimation, child) {
        final tween = Tween(
            begin: const Offset(1.0, 0.0), end: Offset.zero);
        return SlideTransition(
            position: animation.drive(tween),
            child: child,
        );
        },
    );
```

```dart
transitionsBuilder:
    (context, animation, secondaryAnimation, child) {
     return FadeTransition(
         opacity: animation,
         child: child,
   );
    },
```

see also
- https://docs.flutter.dev/cookbook/animation/page-route-animation
- https://docs.page/csells/go_router/transitions#custom-transitions