import 'package:flutter/material.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>();

void closeTransientRoutes() {
  final shellNav = shellNavigatorKey.currentState;
  final rootNav = rootNavigatorKey.currentState;
  shellNav?.popUntil((route) => route is! PopupRoute);
  if (!identical(shellNav, rootNav)) {
    rootNav?.popUntil((route) => route is! PopupRoute);
  }
}
