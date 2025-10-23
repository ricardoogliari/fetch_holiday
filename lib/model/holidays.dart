import 'holiday.dart';
import 'package:json_annotation/json_annotation.dart';

part 'holidays.g.dart';

@JsonSerializable()
class Holidays {
  final List<Holiday> holidays;

  Holidays({required this.holidays});

  factory Holidays.fromJson(Map<String, dynamic> json) =>
      _$HolidaysFromJson(json);

  Map<String, dynamic> toJson() => _$HolidaysToJson(this);
}
