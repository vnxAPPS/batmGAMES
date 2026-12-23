import 'package:flutter/widgets.dart';

import 'results.dart';

/// Даёт результаты всем экранам и перестраивает их при изменениях.
class ResultsScope extends InheritedNotifier<Results> {
  const ResultsScope({
    super.key,
    required Results results,
    required super.child,
  }) : super(notifier: results);

  static Results of(BuildContext context) => maybeOf(context)!;

  static Results? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ResultsScope>()?.notifier;
}
