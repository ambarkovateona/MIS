import '../models/exam.dart';

// Static (hardcoded) list of exams. Intentionally not sorted here;
// sorting by date is done in the list screen.
final List<Exam> examsData = [
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 19, 9, 0),
    rooms: ['Лаб 200в', 'Лаб 215'],
  ),
  Exam(
    subject: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 14, 13, 0),
    rooms: ['Лаб 138', 'Лаб 2'],
  ),
  Exam(
    subject: 'Имплементација на софтверски системи со слободен и отворен код',
    dateTime: DateTime(2026, 11, 28, 10, 0),
    rooms: ['Лаб 3'],
  ),
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 23, 8, 0),
    rooms: ['Лаб 200аб', 'Лаб 200в'],
  ),
  Exam(
    subject: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 4, 12, 0),
    rooms: ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subject: 'Дизајн на интеракцијата човек-компјутер',
    dateTime: DateTime(2027, 1, 27, 15, 0),
    rooms: ['Б 2.2'],
  ),
  Exam(
    subject: 'Вовед во науката за податоци',
    dateTime: DateTime(2026, 12, 10, 9, 0),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subject: 'Напреден веб дизајн',
    dateTime: DateTime(2027, 1, 12, 11, 0),
    rooms: ['Лаб 13'],
  ),
  Exam(
    subject: 'Тестирање на софтвер',
    dateTime: DateTime(2027, 1, 16, 10, 0),
    rooms: ['Лаб 138', 'Лаб 117'],
  ),
  Exam(
    subject: 'Податочно рударење',
    dateTime: DateTime(2027, 2, 1, 9, 0),
    rooms: ['Амфитеатар ФИНКИ', 'Б 3.2'],
  ),
  Exam(
    subject: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 11, 20, 8, 0),
    rooms: ['Амфитеатар ТМФ', 'Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subject: 'Сервисно - ориентирани апликации',
    dateTime: DateTime(2027, 1, 21, 14, 0),
    rooms: ['Лаб 12'],
  ),
  Exam(
    subject: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 18, 10, 0),
    rooms: ['Барака 3.1'],
  ),
  Exam(
    subject: 'Континуирана интеграција и испорака',
    dateTime: DateTime(2027, 1, 29, 12, 0),
    rooms: ['Лаб 200в'],
  ),
  Exam(
    subject: 'Напредни бази на податоци',
    dateTime: DateTime(2027, 2, 3, 13, 0),
    rooms: ['Лаб 215', 'Лаб 117'],
  ),
];
