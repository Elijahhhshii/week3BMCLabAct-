import 'dart:io';

void main() {
  while (true) {
    print('\n= MAIN MENU =');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('3. Exit');

    stdout.write('Enter your choice: ');
    int? choice = int.tryParse(stdin.readLineSync() ?? '');

    if (choice == 1) {
      budgetTracker();
    } else if (choice == 2) {
      gradeCalculator();
    } else if (choice == 3) {
      print('Thank you for using the program!');
      break;
    } else {
      print('Invalid choice. Please try again.');
    }
  }
}

void budgetTracker() {
  print('\n= BUDGET TRACKER =');

  double allowance = readPositiveDouble('Enter monthly allowance: ');
  double food = readPositiveDouble('Food expense: ');
  double transport = readPositiveDouble('Transportation expense: ');
  double school = readPositiveDouble('School materials expense: ');
  double others = readPositiveDouble('Other expenses: ');

  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;

  double percentFood = (food / allowance) * 100;
  double percentTransport = (transport / allowance) * 100;
  double percentSchool = (school / allowance) * 100;
  double percentOthers = (others / allowance) * 100;

  print('\n= RESULT =');
  print('Allowance: ${allowance.toStringAsFixed(2)}');
  print('Total Expenses: ${totalExpenses.toStringAsFixed(2)}');
  print('Remaining Balance: ${remaining.toStringAsFixed(2)}');

  print('\nExpense Percentage:');
  print('Food: ${percentFood.toStringAsFixed(2)}%');
  print('Transportation: ${percentTransport.toStringAsFixed(2)}%');
  print('School Materials: ${percentSchool.toStringAsFixed(2)}%');
  print('Others: ${percentOthers.toStringAsFixed(2)}%');

  if (totalExpenses > allowance) {
    print('\nWarning: Your plan exceeds your allowance!');
  } else if (totalExpenses == allowance) {
    print('\nYou are spending exactly your allowance. No savings left.');
  } else if (totalExpenses < allowance &&
      remaining >= allowance * 0.20) {
    print('\nGreat! You are saving at least 20% of your allowance.');
  } else {
    print('\nYou are within budget, but your savings are less than 20%.');
  }
}

void gradeCalculator() {
  print('\n= GRADE CALCULATOR =');

  stdout.write('Enter number of quizzes: ');
  int? numberOfQuizzes = int.tryParse(stdin.readLineSync() ?? '');

  while (numberOfQuizzes == null || numberOfQuizzes <= 0) {
    stdout.write('Invalid input. Enter again: ');
    numberOfQuizzes = int.tryParse(stdin.readLineSync() ?? '');
  }

  double totalQuiz = 0;
  int validEntries = 0;

  for (int i = 1; i <= numberOfQuizzes; i++) {
    stdout.write('Enter Quiz $i score: ');
    double? score = double.tryParse(stdin.readLineSync() ?? '');

    while (score == null || score < 0 || score > 100) {
      stdout.write('Invalid score. Enter again: ');
      score = double.tryParse(stdin.readLineSync() ?? '');
    }

    totalQuiz += score;
    validEntries++;
  }

  double quizAverage = totalQuiz / numberOfQuizzes;

  double midtermScore =
      readScore('Enter Midterm Score (0-100): ');
  double finalScore =
      readScore('Enter Final Score (0-100): ');

  double finalGrade =
      (quizAverage * 0.30) +
      (midtermScore * 0.30) +
      (finalScore * 0.40);

  print('\n= RESULT =');
  print('Quiz Average: ${quizAverage.toStringAsFixed(2)}');
  print('Final Grade: ${finalGrade.toStringAsFixed(2)}');

  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  } else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  } else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  } else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  } else {
    print('At risk, Aliah. Grade: F');
  }

  print('Valid quiz entries: $validEntries');
}

double readPositiveDouble(String message) {
  stdout.write(message);
  double? value = double.tryParse(stdin.readLineSync() ?? '');

  while (value == null || value <= 0) {
    stdout.write('Invalid input. Enter a positive number: ');
    value = double.tryParse(stdin.readLineSync() ?? '');
  }

  return value;
}

double readScore(String message) {
  stdout.write(message);
  double? score = double.tryParse(stdin.readLineSync() ?? '');

  while (score == null || score < 0 || score > 100) {
    stdout.write('Invalid score. Enter again: ');
    score = double.tryParse(stdin.readLineSync() ?? '');
  }

  return score;
}
