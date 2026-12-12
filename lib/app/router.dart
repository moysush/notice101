import 'package:go_router/go_router.dart';
import 'package:notice101/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

/// One route today. Notices open in place, so there is no detail route.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final goRouter = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const NoticesScreen()),
    ],
  );
  ref.onDispose(goRouter.dispose);
  return goRouter;
}
