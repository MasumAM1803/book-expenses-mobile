// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_transaction_vo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardTransactionVO _$DashboardTransactionVOFromJson(
        Map<String, dynamic> json) =>
    DashboardTransactionVO(
      idx: (json['idx'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num).toInt(),
      monthId: (json['monthId'] as num).toInt(),
      monthName: json['monthName'] as String,
      passiveIncome: (json['passiveIncome'] as num).toDouble(),
      extraIncome: (json['extraIncome'] as num).toDouble(),
      totalOutcome: (json['totalOutcome'] as num).toDouble(),
      statusOutcome: json['statusOutcome'] as bool,
      saving: (json['saving'] as num).toDouble(),
      banking: (json['banking'] as num).toDouble(),
    );

Map<String, dynamic> _$DashboardTransactionVOToJson(
        DashboardTransactionVO instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'id': instance.id,
      'monthId': instance.monthId,
      'monthName': instance.monthName,
      'passiveIncome': instance.passiveIncome,
      'extraIncome': instance.extraIncome,
      'totalOutcome': instance.totalOutcome,
      'statusOutcome': instance.statusOutcome,
      'saving': instance.saving,
      'banking': instance.banking,
    };
