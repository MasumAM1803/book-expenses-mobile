// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_expenses_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookExpensesVO _$BookExpensesVOFromJson(Map<String, dynamic> json) =>
    BookExpensesVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num).toInt(),
      categoryId: (json['categoryId'] as num).toInt(),
      categoryName: (json['categoryName'] as num).toInt(),
      monthId: (json['monthId'] as num).toInt(),
      monthName: json['monthName'] as String,
      totalOutcome: (json['totalOutcome'] as num).toDouble(),
      statusOutcome: json['statusOutcome'] as bool,
      diffOutcome: (json['diffOutcome'] as num).toDouble(),
    );

Map<String, dynamic> _$BookExpensesVOToJson(BookExpensesVO instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'id': instance.id,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'monthId': instance.monthId,
      'monthName': instance.monthName,
      'totalOutcome': instance.totalOutcome,
      'statusOutcome': instance.statusOutcome,
      'diffOutcome': instance.diffOutcome,
    };
