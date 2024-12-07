import 'package:book_expenses/models/book_expenses_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'dashboard_vo.g.dart';

@Entity()
@JsonSerializable()
class DashboardVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'year')
  int year;
  @JsonKey(name: 'bookId')
  int bookId;
  @JsonKey(name: 'totalBalanceOfYear')
  double totalBalanceOfYear;
  @JsonKey(name: 'totalIncomeOfYear')
  double totalIncomeOfYear;
  @JsonKey(name: 'totalExpenseOfYear')
  double totalExpenseOfYear;

  @Backlink('DashboardVO')
  final bookExpensesVOList = ToMany<BookExpensesVO>();

  DashboardVO({
    this.idx = 0,
    required this.bookId,
    required this.year,
    required this.totalBalanceOfYear,
    required this.totalIncomeOfYear,
    required this.totalExpenseOfYear,
  });

  factory DashboardVO.fromJson(Map<String, dynamic> json) => _$DashboardVOFromJson(json);
  Map<String, dynamic> toJson() => _$DashboardVOToJson(this);
}
