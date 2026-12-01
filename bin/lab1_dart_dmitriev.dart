void main() {
  // String name = 'Артём';
  //int age = 20;
  //double height = 1.75;
  // bool isStudent = true;

  //const String appName = 'lab1';
  //final int startYear = 2026;
  // print('$appName started in $startYear');

  // String? nickname = null;
  // String display = nickname ?? 'аноним';
  // print(display);

  // List<int> numbers = [3, 1, 4, 1, 5, 9];
  //numbers.sort((a, b) => b - a);
  // print(numbers);

  //List<String> names = ['Олег', 'Георгий', 'Антон'];
  //List<String> upper = names.map((name) => name.toUpperCase()).toList();
  //print(upper);
  //List<String> longNames = names.where((name) => name.length > 4).toList();
  //print(longNames);

  //print(name);
  //print(age);
  //print(height);
  //print(isStudent);

  // print('Привет, $name! Тебе $age лет.');
  // print('через 5 лет тебе будет ${age + 5} лет.');
  //print('Рост: ${height} м, студент: $isStudent');

  double average(List<int> grades) {
    if (grades.isEmpty) return 0;
    int sum = 0;
    for (var grade in grades) {
      sum += grade;
    }
    return sum / grades.length;
  }

  int maxGrade(List<int> grades) {
    int max = grades[0];
    for (var grade in grades) {
      if (grade > max) max = grade;
    }
    return max;
  }

  int minGrade(List<int> grades) {
    int min = grades[0];
    for (var grade in grades) {
      if (grade < min) min = grade;
    }
    return min;
  }

  String letterGrade(double avg) {
    if (avg >= 4.5) return 'отлично';
    if (avg >= 3.5) return 'хорошо';
    if (avg >= 2.5) return 'удовлетворительно';
    return 'неудовлетворительно';
  }

  void printStats({required String name, required List<int> grades}) {
    double avg = average(grades);
    print(' $name');
    print(' оценки: $grades');
    print(' среднее: ${avg.toStringAsFixed(2)}');
    print(' макс: ${maxGrade(grades)}, мин: ${minGrade(grades)}');
    print(' итог: ${letterGrade(avg)}');
    print('');
  }

  Map<String, List<int>> students = {
    'Олег': [5, 4, 5, 3, 4, 5],
    'Данил': [5, 4, 2, 4, 4, 5],
    'Антон': [3, 4, 5, 5, 5, 5],
  };
  print('Анализация');
  students.forEach((name, grades) {
    printStats(name: name, grades: grades);
  });
  print('Общая статистика');
  int totalStudents = students.length;
  print('Всего студентов: $totalStudents');

  int excelentCount = 0;
  students.forEach((name, grades) {
    if (average(grades) >= 4.5) excelentCount++;
  });
  print('Отличников: $excelentCount из $totalStudents');
}
