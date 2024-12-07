import 'package:book_expenses/models/dashboard_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'book_expenses_vo.g.dart';

@Entity()
@JsonSerializable()
class BookExpensesVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'id')
  int id;
  @JsonKey(name: 'categoryId')
  int categoryId;
  @JsonKey(name: 'categoryName')
  int categoryName;
  @JsonKey(name: 'monthId')
  int monthId;
  @JsonKey(name: 'monthName')
  String monthName;
  @JsonKey(name: 'totalOutcome')
  double totalOutcome;
  @JsonKey(name: 'statusOutcome')
  bool statusOutcome;  // true: save | false: over
  @JsonKey(name: 'diffOutcome')
  double diffOutcome;

  final dashboardVO = ToOne<DashboardVO>();

  BookExpensesVO({
    this.idx = 0,
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.monthId,
    required this.monthName,
    required this.totalOutcome,
    required this.statusOutcome,
    required this.diffOutcome,
  });

  factory BookExpensesVO.fromJson(Map<String, dynamic> json) => _$BookExpensesVOFromJson(json);
  Map<String, dynamic> toJson() => _$BookExpensesVOToJson(this);
}
