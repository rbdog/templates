import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'pages/home_page.dart';
import 'pages/sign_in_page.dart';
import 'pages/todo_edit_page.dart';
import 'pages/todo_list_page.dart';
import 'observers/app_maint_observer.dart';
import 'observers/app_updated_observer.dart';
import 'observers/notified_observer.dart';
import 'observers/signed_in_observer.dart';
import 'observers/splash_completed_observer.dart';

/// Provide GoRouter
final goRouterProvider = Provider((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: false,
    routes: [
      // スプラッシュ画面が終わらないと見れない画面範囲
      ShellRoute(
        builder: (_, _, child) {
          return SplashCompletedObserver(builder: () => child);
        },
        routes: [
          // 新しいアプリにバージョンアップしないと見れない画面範囲
          ShellRoute(
            builder: (_, _, child) {
              return AppUpdatedObserver(builder: (_) => child);
            },
            routes: [
              // メンテナンス中は見れない画面範囲
              ShellRoute(
                builder: (_, _, child) {
                  return AppMaintObserver(builder: () => child);
                },
                routes: [
                  // 通知を受け取れる画面範囲
                  ShellRoute(
                    builder: (_, _, child) {
                      return NotifiedObserver(builder: (_) => child);
                    },
                    routes: [
                      // サインイン画面
                      GoRoute(
                        path: '/sign-in',
                        builder: (_, _) => const SignInPage(),
                      ),

                      // サインインしないと見れない画面範囲
                      ShellRoute(
                        builder: (_, _, child) {
                          return SignedInObserver(builder: (_) => child);
                        },
                        routes: [
                          // ホーム画面
                          GoRoute(
                            path: '/',
                            builder: (_, _) => const HomePage(),
                          ),

                          // Todoリスト画面
                          GoRoute(
                            path: '/todos',
                            builder: (_, _) => const TodoListPage(),
                          ),

                          // Todo編集画面
                          GoRoute(
                            path: '/todos/:id/edit',
                            builder: (_, state) {
                              final id = state.pathParameters['id']!;
                              return TodoEditPage(id: id);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
