import 'package:myapp/model/holidays.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: 'https://holidayapi.com/v1')
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @GET(
    '/holidays?key=9cb5e6d4-f854-4f3b-b7d3-d26f497cf481&country=BR&year=2024',
  )
  Future<Holidays> fetchHolidays();
}
