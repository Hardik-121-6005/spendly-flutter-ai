/// One expense. Money is stored as whole cents (int), never as double.
class Expense {
  const Expense({
    this.id,
    required this.title,
    required this.amountCents,
    required this.category,
    required this.date,
  });

  final int? id;
  final String title;
  final int amountCents;
  final String category;
  final DateTime date;

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'amount_cents': amountCents,
        'category': category,
        'date': date.toIso8601String(),
      };

  factory Expense.fromMap(Map<String, Object?> map) => Expense(
        id: map['id'] as int?,
        title: map['title'] as String,
        amountCents: map['amount_cents'] as int,
        category: map['category'] as String,
        date: DateTime.parse(map['date'] as String),
      );

  Expense copyWith({String? title, int? amountCents, String? category, DateTime? date}) =>
      Expense(
        id: id,
        title: title ?? this.title,
        amountCents: amountCents ?? this.amountCents,
        category: category ?? this.category,
        date: date ?? this.date,
      );
}

const categories = ['Food', 'Transport', 'Bills', 'Shopping', 'Fun', 'Other'];
