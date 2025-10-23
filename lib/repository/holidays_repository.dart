import 'package:myapp/service/rest_client.dart';
import 'package:myapp/model/holidays.dart';
import 'package:myapp/util/result.dart';

class HolidaysRepositoryImpl implements HolidaysRepository {
  HolidaysRepositoryImpl({required this.restClient});

  final RestClient restClient;

  @override
  Future<Result<Holidays>> getHolidays() async {
    try {
      final resultBooking = await restClient.fetchHolidays();

      if (resultBooking is Error<Holidays>) {
        return Result.error(Exception('Error fetching holidays'));
      }
      return Result.ok(resultBooking);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}

abstract class HolidaysRepository {
  Future<Result<Holidays>> getHolidays();
}
