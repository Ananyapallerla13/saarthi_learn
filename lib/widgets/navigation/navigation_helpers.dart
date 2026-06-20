import 'package:flutter/material.dart';

void pushRoute(BuildContext context, String route) {
  final current = ModalRoute.of(context)?.settings.name;
  if (current == route) {
    return;
  }
  Navigator.of(context).pushNamed(route);
}

void replaceRoute(BuildContext context, String route) {
  final current = ModalRoute.of(context)?.settings.name;
  if (current == route) {
    return;
  }
  Navigator.of(context).pushReplacementNamed(route);
}

void navigateBack(BuildContext context, String? fallbackRoute) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
    return;
  }
  if (fallbackRoute != null) {
    navigator.pushReplacementNamed(fallbackRoute);
  }
}
