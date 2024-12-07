import 'package:book_expenses/models/dashboard_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'dashboard_transaction_vo.g.dart';

@Entity()
@JsonSerializable()
class DashboardTransactionVO {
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

  final dashboardVO = ToOne<DashboardVO>();

  DashboardTransactionVO({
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

  factory DashboardTransactionVO.fromJson(Map<String, dynamic> json) => _$DashboardTransactionVOFromJson(json);
  Map<String, dynamic> toJson() => _$DashboardTransactionVOToJson(this);
}
