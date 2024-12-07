import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'dashboard_vo.g.dart';

@Entity()
@JsonSerializable()
class DashboardVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'id')
  int id;
  @JsonKey(name: 'monthId')
  int monthId;
  @JsonKey(name: 'monthName')
  String monthName;
  @JsonKey(name: 'passiveIncome')
  double passiveIncome;
  @JsonKey(name: 'extraIncome')
  double extraIncome;
  @JsonKey(name: 'totalOutcome')
  double totalOutcome;
  @JsonKey(name: 'statusOutcome')
  bool statusOutcome;  // true: save | false: over
  @JsonKey(name: 'saving')
  double saving; // money in wallet
  @JsonKey(name: 'banking')
  double banking; // money in banking

  DashboardVO({
    this.idx = 0,
    required this.id,
    required this.monthId,
    required this.monthName,
    required this.passiveIncome,
    required this.extraIncome,
    required this.totalOutcome,
    required this.statusOutcome,
    required this.saving,
    required this.banking,
  });

  factory DashboardVO.fromJson(Map<String, dynamic> json) => _$DashboardVOFromJson(json);
  Map<String, dynamic> toJson() => _$DashboardVOToJson(this);
}
