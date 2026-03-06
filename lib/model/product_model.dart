import 'package:equatable/equatable.dart';
import 'package:todo_app_cubit/model/product_rating.dart';

class ProductModel extends Equatable {
  final String? id;
  final String? image;
  final String? name;
  final ProductRating? rating;
  final num? priceCents;
  final String? category;
  final String? subCategory;
  final List<String>? keywords;
  final String? description;

  const ProductModel({
    required this.id,
    required this.image,
    required this.name,
    required this.rating,
    required this.priceCents,
    required this.category,
    required this.subCategory,
    required this.keywords,
    required this.description,
  });

  @override
  List<Object?> get props => [
    id,
    image,
    name,
    rating,
    priceCents,
    category,
    subCategory,
    keywords,
    description,
  ];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'rating': rating,
      'priceCents': priceCents,
      'category': category,
      'subCategory': subCategory,
      'keywords': keywords,
      'description': description,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      image: map['image'] as String,
      name: map['name'] as String,
      rating: ProductRating.fromMap(map['rating']),
      priceCents: map['priceCents'] as num,
      category: map['category'] as String,
      subCategory: map['subCategory'] as String,
      keywords: List<String>.from(map['keywords']),
      description: map['description'] as String,
    );
  }
}
