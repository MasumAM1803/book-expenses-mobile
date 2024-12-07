import 'package:book_expenses/models/dashboard_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'expenses_item_vo.g.dart';

@Entity()
@JsonSerializable()
class ExpensesItemVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'id')
  int id;
  @JsonKey(name: 'itemName')
  String itemName;
  @JsonKey(name: 'quantity')
  int qty;
  @JsonKey(name: 'price')
  int price;
  @JsonKey(name: 'categoryId')
  int categoryId;
  @JsonKey(name: 'categoryName')
  String categoryName;
  @JsonKey(name: 'monthId')
  int monthId;
  @JsonKey(name: 'monthName')
  String monthName;
  @JsonKey(name: 'amount')
  int amount;
  @JsonKey(name: 'isDone')
  bool isDone;
  @JsonKey(name: 'isDebt')
  bool isDebt;
  @JsonKey(name: 'dateOutcome')
  DateTime dateOutcome;

  final bookExpensesVO = ToOne<ExpensesItemVO>();

  ExpensesItemVO({
    this.idx = 0,
    required this.id,
    required this.itemName,
    required this.qty,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.monthId,
    required this.monthName,
    required this.amount,
    required this.isDone,
    required this.isDebt,
    required this.dateOutcome,
  });

  factory ExpensesItemVO.fromJson(Map<String, dynamic> json) => _$ExpensesItemVOFromJson(json);
  Map<String, dynamic> toJson() => _$ExpensesItemVOToJson(this);
}
