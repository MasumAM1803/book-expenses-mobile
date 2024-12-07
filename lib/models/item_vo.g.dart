// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemVO _$ItemVOFromJson(Map<String, dynamic> json) => ItemVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num).toInt(),
      itemName: json['itemName'] as String,
      price: (json['price'] as num).toInt(),
      isPrimary: json['isPrimary'] as bool,
      isWeek1: json['isWeek1'] as bool? ?? null,
      isWeek2: json['isWeek2'] as bool? ?? null,
      isWeek3: json['isWeek3'] as bool? ?? null,
      isWeek4: json['isWeek4'] as bool? ?? null,
      isWeek5: json['isWeek5'] as bool? ?? null,
    );

Map<String, dynamic> _$ItemVOToJson(ItemVO instance) => <String, dynamic>{
      'idx': instance.idx,
      'id': instance.id,
      'itemName': instance.itemName,
      'price': instance.price,
      'isPrimary': instance.isPrimary,
      'isWeek1': instance.isWeek1,
      'isWeek2': instance.isWeek2,
      'isWeek3': instance.isWeek3,
      'isWeek4': instance.isWeek4,
      'isWeek5': instance.isWeek5,
    };
