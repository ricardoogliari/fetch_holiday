import 'package:myapp/model/holidays.dart';
import 'package:myapp/repository/holidays_repository.dart';
import 'package:myapp/util/command.dart';
import 'package:myapp/util/result.dart';
import 'package:flutter/material.dart';

class HolidaysViewmodel extends ChangeNotifier {
  HolidaysViewmodel({required HolidaysRepository booksRepository})
    : _holidaysRepository = booksRepository {
    getHolidays = Command0(_getHolidays)..execute();
  }

  final HolidaysRepository _holidaysRepository;

  Holidays? _holidays;
  Holidays? get holidays => _holidays;

  late final Command0 getHolidays;

  Future<Result> _getHolidays() async {
    try {
      final result = await _holidaysRepository.getHolidays();
      switch (result) {
        case Ok<Holidays>():
          _holidays = result.value;
          print('Loaded user');
        case Error<Holidays>():
          print('Failed to load user ${result.error}');
      }

      return result;
    } finally {
      notifyListeners();
    }
  }
}
