import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nested/nested.dart';
import 'package:provider/provider.dart';

/// Wraps [child] in [MaterialApp] and, only when providers are supplied, in a
/// [MultiProvider]. Callers pass fully-typed provider widgets (e.g.
/// `ChangeNotifierProvider(create: (_) => RecipesProvider())`) so the concrete
/// type is preserved for `context.watch`/`context.select`.
Widget _harness(
  Widget child,
  List<SingleChildWidget> providers, {
  required bool asScreen,
}) {
  final app = MaterialApp(
    home: asScreen ? child : Scaffold(body: child),
  );
  if (providers.isEmpty) return app;
  return MultiProvider(providers: providers, child: app);
}

/// Pumps a [child] widget that already contains its own [Scaffold] (i.e. a
/// full screen) wrapped in the provided [providers].
Future<void> pumpScreen(
  WidgetTester tester,
  Widget child, {
  List<SingleChildWidget> providers = const [],
  Size size = const Size(800, 1200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_harness(child, providers, asScreen: true));
  await tester.pumpAndSettle();
}

/// Pumps a leaf [child] widget inside a [Scaffold] (for widgets that need a
/// Directionality/MediaQuery ancestor but are not full screens).
Future<void> pumpWidget(
  WidgetTester tester,
  Widget child, {
  List<SingleChildWidget> providers = const [],
  Size size = const Size(800, 1200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_harness(child, providers, asScreen: false));
  await tester.pumpAndSettle();
}
