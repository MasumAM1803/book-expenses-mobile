// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_item_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpensesItemVO _$ExpensesItemVOFromJson(Map<String, dynamic> json) =>
    ExpensesItemVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num).toInt(),
      itemName: json['itemName'] as String,
      qty: (json['quantity'] as num).toInt(),
      price: (json['price'] as num).toInt(),
      categoryId: (json['categoryId'] as num).toInt(),
      categoryName: json['categoryName'] as String,
      monthId: (json['monthId'] as num).toInt(),
      monthName: json['monthName'] as String,
      amount: (json['amount'] as num).toInt(),
      isDone: json['isDone'] as bool,
      isDebt: json['isDebt'] as bool,
      dateOutcome: DateTime.parse(json['dateOutcome'] as String),
    );

Map<String, dynamic> _$ExpensesItemVOToJson(ExpensesItemVO instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'id': instance.id,
      'itemName': instance.itemName,
      'quantity': instance.qty,
      'price': instance.price,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'monthId': instance.monthId,
      'monthName': instance.monthName,
      'amount': instance.amount,
      'isDone': instance.isDone,
      'isDebt': instance.isDebt,
      'dateOutcome': instance.dateOutcome.toIso8601String(),
    };
