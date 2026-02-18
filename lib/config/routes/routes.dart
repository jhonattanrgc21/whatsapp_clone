import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/presentation/presentation.dart';

final routes = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: HomeScreen.name,
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      name: IndividualChatPage.name,
      path: '/individual-chat',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: const IndividualChatPage(),
      ),
    ),
  ],
);
