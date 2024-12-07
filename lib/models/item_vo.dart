import 'package:book_expenses/models/book_expenses_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'item_vo.g.dart';

@Entity()
@JsonSerializable()
class ItemVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'id')
  int id;
  @JsonKey(name: 'itemName')
  String itemName;
  @JsonKey(name: 'price')
  int price;
  @JsonKey(name: 'isPrimary')
  bool isPrimary;
  @JsonKey(name: 'isWeek1')
  bool? isWeek1;
  @JsonKey(name: 'isWeek2')
  bool? isWeek2;
  @JsonKey(name: 'isWeek3')
  bool? isWeek3;
  @JsonKey(name: 'isWeek4')
  bool? isWeek4;
  @JsonKey(name: 'isWeek5')
  bool? isWeek5;

  ItemVO({
    this.idx = 0,
    required this.id,
    required this.itemName,
    required this.price,
    required this.isPrimary,
    this.isWeek1 = null,
    this.isWeek2 = null,
    this.isWeek3 = null,
    this.isWeek4 = null,
    this.isWeek5 = null,
  });

  factory ItemVO.fromJson(Map<String, dynamic> json) => _$ItemVOFromJson(json);
  Map<String, dynamic> toJson() => _$ItemVOToJson(this);
}
