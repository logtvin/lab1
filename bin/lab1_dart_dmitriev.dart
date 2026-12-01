void main() {
  String name = 'Артём';
  int age = 20;
  double height = 1.75;
  bool isStudent = true;

  const String appName = 'lab1';
  final int startYear = 2026;
  print('$appName started in $startYear');

  String? nickname = null;
  String display = nickname ?? 'аноним';
  print(display);

  List<int> numbers = [3, 1, 4, 1, 5, 9];
  numbers.sort((a, b) => b - a);
  print(numbers);

  List<String> names = ['Олег', 'Георгий', 'Антон'];
  List<String> upper = names.map((name) => name.toUpperCase()).toList();
  print(upper);
  List<String> longNames = names.where((name) => name.length > 4).toList();
  print(longNames);

  print(name);
  print(age);
  print(height);
  print(isStudent);

  print('Привет, $name! Тебе $age лет.');
  print('через 5 лет тебе будет ${age + 5} лет.');
  print('Рост: ${height} м, студент: $isStudent');
}
