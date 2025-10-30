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
    'Computer Science': 94.5,
    'Literature': 82.0,
  };

  // Generate a random filename
  String randomFileName = generateRandomFileName();
  
  // Convert the map to a string representation
  String content = mapToString(grades);
  
  // Write the content to the file
  File file = File(randomFileName);
  file.writeAsStringSync(content);
  
  print('Grades have been saved to: $randomFileName');
  print('Content:');
  print(content);
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // Generate a random string of 10 characters
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_grades.txt';
}

String mapToString(Map<String, double> map) {
  StringBuffer buffer = StringBuffer();
  
  buffer.writeln('Student Grades:');
  buffer.writeln('================');
  
  map.forEach((subject, grade) {
    buffer.writeln('$subject: $grade');
  });
  
  buffer.writeln('\nSummary:');
  buffer.writeln('Total subjects: ${map.length}');
  buffer.writeln('Average grade: ${(map.values.reduce((a, b) => a + b) / map.length).toStringAsFixed(2)}');
  
  return buffer.toString();
}