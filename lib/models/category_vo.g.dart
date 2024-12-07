// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryVO _$CategoryVOFromJson(Map<String, dynamic> json) => CategoryVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num).toInt(),
      categoryName: (json['categoryName'] as num).toInt(),
    );

Map<String, dynamic> _$CategoryVOToJson(CategoryVO instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'id': instance.id,
      'categoryName': instance.categoryName,
    };
