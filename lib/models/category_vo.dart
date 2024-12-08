import 'package:book_expenses/models/book_expenses_vo.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:objectbox/objectbox.dart';

part 'category_vo.g.dart';

@Entity()
@JsonSerializable()
class CategoryVO {
  @Id()
  int idx = 0;
  @JsonKey(name: 'id')
  int id;
  @JsonKey(name: 'categoryName')
  String categoryName;

  CategoryVO({
    this.idx = 0,
    required this.id,
    required this.categoryName,
  });

  factory CategoryVO.fromJson(Map<String, dynamic> json) => _$CategoryVOFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryVOToJson(this);
}
