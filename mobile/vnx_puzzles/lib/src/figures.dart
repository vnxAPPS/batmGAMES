/// Фигуры для задач с картинками: форма, сколько штук, заливка, поворот.
library;

enum Shape { circle, square, triangle, star, hexagon, arrow }

enum Fill { empty, half, full }

/// Через сколько шагов по 45° фигура выглядит так же, как в начале.
int symmetrySteps(Shape s) => switch (s) {
  Shape.circle => 1,
  Shape.square => 2,
  Shape.hexagon => 4,
  Shape.triangle || Shape.star || Shape.arrow => 8,
};

class Figure {
  const Figure(
    this.shape, {
    this.count = 1,
    this.fill = Fill.full,
    this.turn = 0,
  });

  final Shape shape;

  /// Сколько одинаковых фигур в клетке: 1–5.
  final int count;
  final Fill fill;

  /// Поворот шагами по 45° по часовой стрелке.
  final int turn;

  Figure copyWith({Shape? shape, int? count, Fill? fill, int? turn}) => Figure(
    shape ?? this.shape,
    count: count ?? this.count,
    fill: fill ?? this.fill,
    turn: turn ?? this.turn,
  );

  /// Поворот, который видно глазом: круг не меняется при повороте, квадрат
  /// повторяется через 90°. Половинная заливка показывает любой поворот.
  int get visibleTurn {
    final t = turn % 8;
    return fill == Fill.half ? t : t % symmetrySteps(shape);
  }

  /// Ключ того, как фигура выглядит: две фигуры с одним ключом неразличимы.
  String get look => '${shape.name}/$count/${fill.name}/$visibleTurn';

  bool looksLike(Figure other) => look == other.look;

  @override
  String toString() => look;
}
