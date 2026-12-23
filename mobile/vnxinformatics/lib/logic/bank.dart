// Банк вопросов vnxINFORMATICS. Вопросы и разборы написаны для vnxINFORMATICS;
// факты сверены по справке производителей (Apple, Google, Microsoft) и
// открытым материалам по цифровой грамотности. Чужие тексты и наборы вопросов
// не копируются, логотипов нет.

import 'bank/computer.dart';
import 'bank/internet.dart';
import 'bank/keys.dart';
import 'bank/phone.dart';
import 'core.dart';

const bank = <Question>[...computer, ...internet, ...phone, ...keys];

List<Question> byCategory(Category c) => [
  for (final q in bank)
    if (q.category == c) q,
];

/// Вопросы «правда или миф».
List<Question> get facts => [
  for (final q in bank)
    if (q.kind == Kind.fact) q,
];
