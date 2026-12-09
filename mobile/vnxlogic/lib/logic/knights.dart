// Рыцари и лжецы: рыцарь всегда говорит правду, лжец всегда лжёт. Решение —
// перебор всех раскладок «кто есть кто»; верная раскладка должна быть одна.

import 'core.dart';

sealed class Prop {
  const Prop();
  bool eval(List<bool> knight);
}

class Knight extends Prop {
  const Knight(this.who);
  final int who;
  @override
  bool eval(List<bool> k) => k[who];
}

class Knave extends Prop {
  const Knave(this.who);
  final int who;
  @override
  bool eval(List<bool> k) => !k[who];
}

class Both extends Prop {
  const Both(this.a, this.b);
  final Prop a, b;
  @override
  bool eval(List<bool> k) => a.eval(k) && b.eval(k);
}

class Either extends Prop {
  const Either(this.a, this.b);
  final Prop a, b;
  @override
  bool eval(List<bool> k) => a.eval(k) || b.eval(k);
}

class SameKind extends Prop {
  const SameKind(this.a, this.b);
  final int a, b;
  @override
  bool eval(List<bool> k) => k[a] == k[b];
}

class KnightCount extends Prop {
  const KnightCount(this.n);
  final int n;
  @override
  bool eval(List<bool> k) => k.where((x) => x).length == n;
}

/// «Хотя бы один из нас лжец».
class SomeKnave extends Prop {
  const SomeKnave();
  @override
  bool eval(List<bool> k) => k.any((x) => !x);
}

class Claim {
  const Claim(this.speaker, this.prop, this.text);
  final int speaker;
  final Prop prop;
  final Tr text;
}

const knightsRule = Tr(
  'Рыцари всегда говорят правду, лжецы всегда лгут.',
  'Knights always tell the truth; knaves always lie.',
  'Şövalyeler hep doğruyu söyler; yalancılar hep yalan söyler.',
);

class KnightsQuestion extends Question {
  const KnightsQuestion({
    required super.id,
    required super.difficulty,
    required this.people,
    required this.claims,
    required this.choices,
    required this.answer,
    required this.explanation,
  });

  final List<Tr> people;
  final List<Claim> claims;

  /// Варианты: подпись и раскладка «кто рыцарь».
  final List<(Tr, List<bool>)> choices;

  @override
  final int answer;

  @override
  final Tr explanation;

  @override
  Category get category => Category.knights;

  @override
  List<Tr> get premises => [knightsRule, for (final c in claims) c.text];

  @override
  Tr get prompt =>
      const Tr('Кто из них рыцарь?', 'Who is a knight?', 'Kim şövalye?');

  @override
  List<TextOption> get options => [for (final c in choices) TextOption(c.$1)];

  /// Раскладки, где рыцари говорят правду, а лжецы — ложь.
  List<List<bool>> get consistent {
    final n = people.length;
    return [
      for (var bits = 0; bits < (1 << n); bits++)
        if (() {
          final k = [for (var i = 0; i < n; i++) bits & (1 << i) != 0];
          return claims.every((c) => c.prop.eval(k) == k[c.speaker]);
        }())
          [for (var i = 0; i < n; i++) bits & (1 << i) != 0],
    ];
  }

  @override
  List<String> verify() {
    final sols = consistent;
    if (sols.length != 1) return ['$id: ${sols.length} consistent assignments'];
    bool eq(List<bool> a, List<bool> b) =>
        a.length == b.length &&
        [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((x) => x);
    final errors = <String>[];
    if (!eq(choices[answer].$2, sols.single)) {
      errors.add('$id: the answer is not the solution ${sols.single}');
    }
    for (var i = 0; i < choices.length; i++) {
      if (i != answer && eq(choices[i].$2, sols.single)) {
        errors.add('$id: option $i is also the solution');
      }
    }
    return errors;
  }
}
