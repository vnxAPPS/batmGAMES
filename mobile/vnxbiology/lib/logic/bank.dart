// Банк вопросов vnxBIOLOGY. Вопросы и разборы написаны для vnxBIOLOGY; факты
// сверены по открытым учебникам (OpenStax Biology, CC BY 4.0) и научным
// публикациям. Чужие тексты и наборы вопросов не копируются.

import 'bank/fauna.dart';
import 'bank/flora.dart';
import 'bank/human.dart';
import 'bank/micro.dart';
import 'core.dart';

const bank = <Question>[...flora, ...fauna, ...human, ...micro];

List<Question> byCategory(Category c) => [
  for (final q in bank)
    if (q.category == c) q,
];

/// Вопросы «правда или миф».
List<Question> get facts => [
  for (final q in bank)
    if (q.kind == Kind.fact) q,
];
