import 'dart:io';
import 'dart:math';

void main() {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
    'Physical Education': 87.0,
  };

  // Generate a random file name
  String randomFileName = generateRandomFileName();
  
  // Save the grades map to the file
  saveGradesToFile(grades, randomFileName);
  
  print('Grades have been saved to file: $randomFileName');
  print('Grades stored:');
  grades.forEach((subject, grade) => print('  $subject: $grade'));
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return 'grades_$randomString.txt';
}

void saveGradesToFile(Map<String, double> grades, String fileName) {
  File file = File(fileName);
  
  // Convert the map to a string representation
  StringBuffer content = StringBuffer();
  content.writeln('Student Grades:');
  content.writeln('=================');
  
  grades.forEach((subject, grade) {
    content.writeln('$subject: $grade');
  });
  
  // Write the content to the file
  file.writeAsStringSync(content.toString());
}