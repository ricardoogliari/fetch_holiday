// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holidays.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Holidays _$HolidaysFromJson(Map<String, dynamic> json) => Holidays(
  holidays: (json['holidays'] as List<dynamic>)
      .map((e) => Holiday.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HolidaysToJson(Holidays instance) => <String, dynamic>{
  'holidays': instance.holidays,
};
