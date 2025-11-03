import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() {
  // Create a Map to store grades
  Map<String, double> grades = {
    'Mathematics': 85.5,
    'Science': 92.0,
    'English': 78.5,
    'History': 88.0,
    'Art': 95.5,
  };

  print('Original grades:');
  grades.forEach((subject, grade) => print('$subject: $grade'));

  // Generate a random filename
  String randomFileName = generateRandomFileName();
  String fileName = '${randomFileName}.json';

  // Save the Map to a file
  try {
    File file = File(fileName);
    String jsonString = jsonEncode(grades);
    file.writeAsStringSync(jsonString);
    print('\nGrades saved to file: $fileName');
    
    // Verify by reading the file back
    String content = file.readAsStringSync();
    Map<String, dynamic> readGrades = jsonDecode(content);
    print('\nData read back from file:');
    readGrades.forEach((subject, grade) => print('$subject: $grade'));
  } catch (e) {
    print('Error writing to file: $e');
  }
}

String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  int length = 10; // Length of the random filename
  
  String randomString = String.fromCharCodes(
    Iterable.generate(
      length,
      (_) => chars.codeUnitAt(random.nextInt(chars.length)),
    ),
  );
  
  return 'grades_$randomString';
}