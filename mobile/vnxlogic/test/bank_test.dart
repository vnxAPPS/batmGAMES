import 'package:flutter_test/flutter_test.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/lessons.dart';
import 'package:vnxlogic/logic/questions.dart';
import 'package:vnxlogic/logic/textbook.dart';

void main() {
  test('every question is sound: the answer is computed by logic', () {
    final errors = [for (final q in bank) ...q.verify()];
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  test('ids are unique', () {
    final ids = bank.map((q) => q.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test(
    'every active rubric has a lesson and easy, medium and hard questions',
    () {
      for (final c in activeCategories) {
        expect(lessons[c], isNotNull, reason: '$c');
        final d = byCategory(c).map((q) => q.difficulty).toSet();
        expect(d, containsAll([1, 2, 3]), reason: '$c has difficulties $d');
      }
    },
  );

  test('only logic: the four laws, what follows, syllogism rules, knights; the author rubric hidden while empty', () {
    expect(activeCategories, [
      Category.identity,
      Category.contradiction,
      Category.excludedMiddle,
      Category.sufficientReason,
      Category.follows,
      Category.syllogism,
      Category.knights,
    ]);
  });

  test('answers are not always in the same place', () {
    for (final c in activeCategories) {
      final slots = byCategory(c).map((q) => q.answer).toSet();
      expect(
        slots.length,
        greaterThanOrEqualTo(2),
        reason: '$c answers: $slots',
      );
    }
  });

  test('texts are filled in all three languages', () {
    for (final q in bank) {
      for (final t in [
        q.prompt,
        q.explanation,
        ...q.premises,
        for (final o in q.options) o.text,
      ]) {
        for (final s in t.all) {
          expect(s.trim(), isNotEmpty, reason: q.id);
        }
      }
    }
    for (final l in lessons.values) {
      for (final t in [l.title, l.law, ...l.body]) {
        for (final s in t.all) {
          expect(s.trim(), isNotEmpty);
        }
      }
    }
  });

  group('logic engines', () {
    test('propositional: valid and invalid forms', () {
      const a = PropSentence(V('a'), Tr('a', 'a', 'a'));
      const b = PropSentence(V('b'), Tr('b', 'b', 'b'));
      const ab = PropSentence(Imp(V('a'), V('b')), Tr('a→b', 'a→b', 'a→b'));
      const notA = PropSentence(Not(V('a')), Tr('¬a', '¬a', '¬a'));
      const notB = PropSentence(Not(V('b')), Tr('¬b', '¬b', '¬b'));
      expect(judge([ab, a], b), Verdict.yes, reason: 'modus ponens');
      expect(judge([ab, notB], notA), Verdict.yes, reason: 'modus tollens');
      expect(
        judge([ab, b], a),
        Verdict.cannotTell,
        reason: 'affirming the consequent',
      );
      expect(
        judge([ab, notA], notB),
        Verdict.cannotTell,
        reason: 'denying the antecedent',
      );
      expect(judge([a, notA], b), isNull, reason: 'contradictory premises');
    });

    test('categorical: the square of opposition', () {
      const t = [
        Term('с', 'с', 's', 's', 's', 's'),
        Term('п', 'п', 'p', 'p', 'p', 'p'),
      ];
      CatSentence s(Quant q) => CatSentence(Stmt(q, 0, 1), t);
      bool canBoth(Quant x, Quant y, {required bool truth}) =>
          truthTable([s(x), s(y)]).any((r) => r[0] == truth && r[1] == truth);
      // Противоречащие: не оба истинны и не оба ложны.
      expect(canBoth(Quant.all, Quant.someNot, truth: true), isFalse);
      expect(canBoth(Quant.all, Quant.someNot, truth: false), isFalse);
      expect(canBoth(Quant.no, Quant.some, truth: false), isFalse);
      // Противные: не оба истинны, но оба ложны — могут.
      expect(canBoth(Quant.all, Quant.no, truth: true), isFalse);
      expect(canBoth(Quant.all, Quant.no, truth: false), isTrue);
      // Подпротивные: оба истинны — могут, оба ложны — нет.
      expect(canBoth(Quant.some, Quant.someNot, truth: true), isTrue);
      expect(canBoth(Quant.some, Quant.someNot, truth: false), isFalse);
    });

    test('a four-term syllogism is invalid', () {
      // Все M1 — P; все S — M2; значит, все S — P: нет, если M1 ≠ M2.
      final premises = [
        const Stmt(Quant.all, 1, 3),
        const Stmt(Quant.all, 0, 2),
      ];
      expect(
        judgeStmts(premises, const Stmt(Quant.all, 0, 3), 4),
        Verdict.cannotTell,
      );
      expect(
        judgeStmts(
          [for (final p in premises) p.rename(2, 1)],
          const Stmt(Quant.all, 0, 3),
          4,
        ),
        Verdict.yes,
      );
    });
  });

  group('verify catches broken questions', () {
    const t = [
      Term('а', 'а', 'a', 'a', 'a', 'a'),
      Term('б', 'б', 'b', 'b', 'b', 'b'),
      Term('в', 'в', 'c', 'c', 'c', 'c'),
    ];

    test('wrong inference verdict', () {
      const q = InferenceQuestion(
        id: 'bad',
        difficulty: 1,
        given: [CatSentence(Stmt(Quant.all, 0, 1), t)],
        conclusion: CatSentence(Stmt(Quant.all, 1, 0), t),
        verdict: Verdict.yes,
        explanation: Tr('-', '-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('a pair called compatible when it is not', () {
      const q = PairQuestion(
        id: 'bad',
        difficulty: 1,
        bothFalse: false,
        possible: true,
        a: PropSentence(V('x'), Tr('x', 'x', 'x')),
        b: PropSentence(Not(V('x')), Tr('¬x', '¬x', '¬x')),
        explanation: Tr('-', '-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('negation with two equivalent right answers', () {
      const q = NegationQuestion(
        id: 'bad',
        difficulty: 1,
        statement: CatSentence(Stmt(Quant.some, 0, 1), t),
        choices: [
          CatSentence(Stmt(Quant.no, 0, 1), t),
          CatSentence(Stmt(Quant.no, 1, 0), t),
        ],
        explanation: Tr('-', '-', '-'),
      );
      expect(q.verify().single, contains('2 options'));
    });

    test('an equivocation that is really valid', () {
      const q = EquivocationQuestion(
        id: 'bad',
        difficulty: 1,
        terms: 4,
        split: 2,
        merged: 1,
        lines: [Tr('-', '-', '-')],
        model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 3)],
        conclusion: Stmt(Quant.all, 0, 3),
        flaw: Flaw.equivocation,
        explanation: Tr('-', '-', '-'),
      );
      expect(q.verify().join(), contains('logic gives Flaw.none'));
    });

    test('knights puzzle with two solutions', () {
      const q = KnightsQuestion(
        id: 'bad',
        difficulty: 1,
        people: [Tr('А', 'A', 'A'), Tr('Б', 'B', 'B')],
        claims: [Claim(0, Knight(0), Tr('-', '-', '-'))],
        choices: [
          (Tr('-', '-', '-'), [true, true]),
          (Tr('-', '-', '-'), [false, false]),
        ],
        answer: 0,
        explanation: Tr('-', '-', '-'),
      );
      expect(q.verify().single, contains('consistent assignments'));
    });
  });

  test('what follows: exactly one of three options follows', () {
    final fw = byCategory(Category.follows);
    expect(fw.length, 30);
    for (final q in fw) {
      expect(q.options.length, 3, reason: q.id);
    }
  });

  test('verify catches a follows question with two right options', () {
    const q = FollowsQuestion(
      id: 'bad',
      difficulty: 1,
      given: [PropSentence(And(V('a'), V('b')), Tr('-', '-', '-'))],
      choices: [
        PropSentence(V('a'), Tr('a', 'a', 'a')),
        PropSentence(V('b'), Tr('b', 'b', 'b')),
        PropSentence(V('c'), Tr('c', 'c', 'c')),
      ],
      explanation: Tr('-', '-', '-'),
    );
    expect(q.verify().single, contains('2 options follow'));
  });

  group('seven rules of the syllogism', () {
    const s = 0, m = 1, p = 2;
    Stmt a(int x, int y) => Stmt(Quant.all, x, y);
    Stmt e(int x, int y) => Stmt(Quant.no, x, y);
    Stmt i(int x, int y) => Stmt(Quant.some, x, y);
    Stmt o(int x, int y) => Stmt(Quant.someNot, x, y);

    test('classic valid moods break no rule and models agree', () {
      final moods = {
        'Barbara': (a(m, p), a(s, m), a(s, p)),
        'Celarent': (e(m, p), a(s, m), e(s, p)),
        'Darii': (a(m, p), i(s, m), i(s, p)),
        'Ferio': (e(m, p), i(s, m), o(s, p)),
        'Cesare': (e(p, m), a(s, m), e(s, p)),
        'Camestres': (a(p, m), e(s, m), e(s, p)),
        'Baroco': (a(p, m), o(s, m), o(s, p)),
        'Disamis': (i(m, p), a(m, s), i(s, p)),
        'Bocardo': (o(m, p), a(m, s), o(s, p)),
        'Ferison': (e(m, p), i(m, s), o(s, p)),
      };
      for (final MapEntry(key: name, value: (maj, min, c)) in moods.entries) {
        expect(brokenRules(maj, min, c), isEmpty, reason: name);
        expect(judgeStmts([maj, min], c, 3), Verdict.yes, reason: name);
      }
    });

    test('each rule is caught on its textbook example', () {
      expect(brokenRules(a(p, m), a(s, m), a(s, p)), {2});
      expect(brokenRules(a(m, p), e(s, m), e(s, p)), {3});
      expect(brokenRules(e(m, p), e(s, m), e(s, p)), {4});
      expect(brokenRules(e(p, m), a(s, m), a(s, p)), {5});
      expect(brokenRules(a(p, m), a(m, s), o(s, p)), {5});
      expect(brokenRules(i(m, p), i(s, m), i(s, p)), {2, 6});
      expect(brokenRules(a(m, p), i(s, m), a(s, p)), {3, 7});
      expect(brokenRules(a(m, p), a(s, 3), a(s, p)), {1});
    });

    test(
      'rules and model checking agree on all 256 moods of the four figures',
      () {
        final forms = [a, e, i, o];
        for (final f1 in forms) {
          for (final f2 in forms) {
            for (final f3 in forms) {
              for (final fig in [
                (f1(m, p), f2(s, m)),
                (f1(p, m), f2(s, m)),
                (f1(m, p), f2(m, s)),
                (f1(p, m), f2(m, s)),
              ]) {
                final c = f3(s, p);
                final valid = judgeStmts([fig.$1, fig.$2], c, 3) == Verdict.yes;
                expect(
                  brokenRules(fig.$1, fig.$2, c).isEmpty,
                  valid,
                  reason: '${fig.$1.q} ${fig.$2.q} ${c.q}',
                );
              }
            }
          }
        }
      },
    );

    test('the rubric has 13 questions and every option is a rule label', () {
      final sy = byCategory(Category.syllogism);
      expect(sy.length, 13);
      for (final q in sy.cast<SyllogismRuleQuestion>()) {
        expect(q.choices.every(ruleOptions.containsKey), isTrue, reason: q.id);
      }
    });
  });

  test('the textbook: six chapters in all three languages, ending with the seven rules', () {
    expect(textbook.length, 6);
    for (final ch in textbook) {
      for (final t in [
        ch.title,
        for (final b in ch.blocks) ...[b.text, ?b.title],
      ]) {
        for (final s in t.all) {
          expect(s.trim(), isNotEmpty);
        }
      }
    }
    final rules = textbook.last.blocks.where((b) => b.kind == BlockKind.rule);
    expect(rules.length, 7);
    expect(textbook.last.practice, Category.syllogism);
  });

  test('Turkish copula follows vowel harmony and voiceless endings', () {
    expect(trCopula('kedi'), 'kedidir');
    expect(trCopula('başarılı'), 'başarılıdır');
    expect(trCopula('şair'), 'şairdir');
    expect(trCopula('hayalperest'), 'hayalperesttir');
    expect(trCopula('zip'), 'ziptir');
    expect(trCopula('blorg'), 'blorgdur');
    expect(trCopula('trolk'), 'trolktur');
    expect(trCopula('bublük'), 'bublüktür');
    expect(trCopula('fruşka'), 'fruşkadır');
    expect(trCopula('yüzücü'), 'yüzücüdür');
    expect(trCopula('mumboz kabuğu'), 'mumboz kabuğudur');
    expect(trCopula('göz'), 'gözdür');
  });

  test('Turkish is a real translation, not a copy of English', () {
    final same = <String>{};
    for (final q in bank) {
      for (final t in [
        q.prompt,
        q.explanation,
        ...q.premises,
        for (final o in q.options) o.text,
      ]) {
        if (t.tr == t.en) same.add(t.en);
      }
    }
    for (final l in lessons.values) {
      for (final t in [l.title, l.law, ...l.body, l.example, l.mistake]) {
        if (t.tr == t.en && t.en != '—') same.add(t.en);
      }
    }
    for (final ch in textbook) {
      for (final b in ch.blocks) {
        if (b.text.tr == b.text.en) same.add(b.text.en);
      }
    }
    expect(same, isEmpty);
  });

  test(
    'generated Turkish statements: Bütün / Hiçbir / Bazı with the copula',
    () {
      const cat = Term('кот', 'коты', 'cat', 'cats', 'kedi', 'kediler');
      const veg = Term(
        'вегетарианец',
        'вегетарианцы',
        'vegetarian',
        'vegetarians',
        'vejetaryen',
        'vejetaryenler',
      );
      const t = [cat, veg];
      expect(
        const Stmt(Quant.all, 0, 1).text(t).tr,
        'Bütün kediler vejetaryendir.',
      );
      expect(
        const Stmt(Quant.no, 0, 1).text(t).tr,
        'Hiçbir kedi vejetaryen değildir.',
      );
      expect(
        const Stmt(Quant.some, 0, 1).text(t).tr,
        'Bazı kediler vejetaryendir.',
      );
      expect(
        const Stmt(Quant.someNot, 0, 1).text(t).tr,
        'Bazı kediler vejetaryen değildir.',
      );
    },
  );

  group('Turkish keeps the logic', () {
    List<Sentence> sentences(Question q) => switch (q) {
      InferenceQuestion() => [...q.given, q.conclusion],
      PairQuestion() => [q.a, q.b],
      NegationQuestion() => [q.statement, ...q.choices],
      FollowsQuestion() => [...q.given, ...q.background, ...q.choices],
      _ => <Sentence>[],
    };
    bool has(F f, bool Function(F) p) =>
        p(f) ||
        switch (f) {
          V() => false,
          Not(f: final a) => has(a, p),
          And(:final a, :final b) ||
          Or(:final a, :final b) ||
          Imp(:final a, :final b) => has(a, p) || has(b, p),
        };

    test('every statement carries its quantifier or connective in Turkish', () {
      final quant = {
        Quant.all: RegExp(
          r'Bütün|\bHer\b|\bher\b|herkes|hepsi|yoktur|Birkaç|Birçok',
        ),
        Quant.no: RegExp(r'Hiçbir|hiç(?=[\s.,]|$)'),
        Quant.some: RegExp(r'Bazı|bazı|En azından|doğru değildir'),
        Quant.someNot: RegExp(r'Bazı|bazıları|doğru değildir|çıkabilir'),
      };
      final or = RegExp(r'ya da|\bya\b|veya');
      final ifs = RegExp(
        r'(sa|se|san|sen|ise)\b|yınca|yince|dığında|diğinde|zaman|ancak ve ancak|yalnızca|olmadan|sonra|hepsi değildir',
      );
      // Сказано другими словами, как и в оригинале.
      const lexical = {
        'İkisinden tam olarak biri gelecek.',
        'Uysal bir jujelka okşanabilir.',
      };
      final bad = <String>[];
      for (final q in bank) {
        for (final s in sentences(q)) {
          final t = s.text.tr;
          if (lexical.contains(t)) continue;
          switch (s) {
            case CatSentence(:final stmt):
              if (!quant[stmt.q]!.hasMatch(t)) {
                bad.add('${q.id}: ${stmt.q.name}: $t');
              }
            case PropSentence(:final formula):
              final f = formula is Not ? formula.f : formula;
              if (f is Or && !or.hasMatch(t)) bad.add('${q.id}: or: $t');
              if (has(formula, (x) => x is Imp) && !ifs.hasMatch(t)) {
                bad.add('${q.id}: if: $t');
              }
          }
        }
      }
      expect(bad, isEmpty, reason: bad.join('\n'));
    });

    test('no ambiguous Turkish constructions, textbook spelling', () {
      final texts = <String>[
        for (final q in bank)
          for (final t in [
            q.prompt,
            q.explanation,
            ...q.premises,
            for (final o in q.options) o.text,
          ])
            t.tr,
        for (final l in lessons.values)
          for (final t in [l.title, l.law, ...l.body, l.example, l.mistake])
            t.tr,
        for (final ch in textbook) ...[
          ch.title.tr,
          for (final b in ch.blocks) ...[b.text.tr, ?b.title?.tr],
        ],
      ];
      final banned = {
        // «Her X … değil» — и «не каждый», и «ни один»: пишем
        // «Bütün X’lerin … olduğu doğru değildir».
        RegExp(
          r'(^|[.!?“] *)Her [^—.]*(değildir|değil|mez|maz|medi|madı)(?=[\s.,!?”]|$)',
        ): 'Her … değil',
        RegExp(r'(^|\s)her \S+ \S*(medi|madı)(?=[\s.,!?”]|$)'): 'her … -medi',
        // «hem A hem B değil» без «Hiçbir» — «не оба» или «ни то, ни другое».
        RegExp(r'^(?!.*Hiçbir).*hem \S+ hem \S+ değil'): 'hem … hem … değil',
        // Как в учебнике логики Минобразования Турции.
        RegExp(r'\b[Oo] halde\b|halin\b'): 'hâl without circumflex',
        RegExp(r'Altlık|A-değil'): 'old term',
        RegExp(r'kaşındığında'): 'itch, not scratch',
      };
      final bad = [
        for (final t in texts)
          for (final e in banned.entries)
            if (e.key.hasMatch(t)) '${e.value}: $t',
      ];
      expect(bad, isEmpty, reason: bad.join('\n'));
    });
  });
}
