import 'package:equatable/equatable.dart';

class ProductRating extends Equatable {
  final num? stars;
  final int? count;

  const ProductRating({required this.stars, required this.count});

  @override
  List<Object?> get props => [stars, count];

  Map<String, dynamic> toMap() {
    return {'stars': stars, 'count': count};
  }

  factory ProductRating.fromMap(Map<String, dynamic> map) {
    return ProductRating(
      stars: map['stars'] as num,
      count: map['count'] as int,
    );
  }
}
