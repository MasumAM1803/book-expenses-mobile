// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardVO _$DashboardVOFromJson(Map<String, dynamic> json) => DashboardVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      bookId: (json['bookId'] as num).toInt(),
      year: (json['year'] as num).toInt(),
      totalBalanceOfYear: (json['totalBalanceOfYear'] as num).toDouble(),
      totalIncomeOfYear: (json['totalIncomeOfYear'] as num).toDouble(),
      totalExpenseOfYear: (json['totalExpenseOfYear'] as num).toDouble(),
    );

Map<String, dynamic> _$DashboardVOToJson(DashboardVO instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'year': instance.year,
      'bookId': instance.bookId,
      'totalBalanceOfYear': instance.totalBalanceOfYear,
      'totalIncomeOfYear': instance.totalIncomeOfYear,
      'totalExpenseOfYear': instance.totalExpenseOfYear,
    };
