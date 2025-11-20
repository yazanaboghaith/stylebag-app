class Products {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  Products({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
    title: json['title'] ?? '',
    price: (json['price'] is num)
        ? (json['price'] as num).toDouble()
        : double.tryParse(json['price'].toString()) ?? 0.0,
    description: json['description'] ?? '',
    category: json['category'] ?? '',
    image: json['image'] ?? '',
    rating: json['rating'] != null
        ? Rating.fromJson(json['rating'])
        : Rating(rate: 0.0, count: 0),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'description': description,
    'category': category,
    'image': image,
    'rating': rating.toJson(),
  };
}

class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    rate: (json['rate'] is num)
        ? (json['rate'] as num).toDouble()
        : double.tryParse(json['rate'].toString()) ?? 0.0,
    count: json['count'] is int
        ? json['count']
        : int.tryParse(json['count'].toString()) ?? 0,
  );

  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};
}
