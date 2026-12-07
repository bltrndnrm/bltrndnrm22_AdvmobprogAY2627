class Cart {
  const Cart({
    required this.id,
    required this.products,
    required this.total,
    required this.discountedTotal,
    required this.userId,
    required this.totalProducts,
    required this.totalQuantity,
  });

  final int id;
  final List<CartProduct> products;
  final double total;
  final double discountedTotal;
  final int userId;
  final int totalProducts;
  final int totalQuantity;

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        id: json['id'] as int,
        products: (json['products'] as List<dynamic>)
            .map((item) => CartProduct.fromJson(item as Map<String, dynamic>))
            .toList(),
        total: (json['total'] as num).toDouble(),
        discountedTotal: (json['discountedTotal'] as num).toDouble(),
        userId: json['userId'] as int,
        totalProducts: json['totalProducts'] as int,
        totalQuantity: json['totalQuantity'] as int,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'products': products.map((item) => item.toJson()).toList(),
        'total': total,
        'discountedTotal': discountedTotal,
        'userId': userId,
        'totalProducts': totalProducts,
        'totalQuantity': totalQuantity,
      };
}

class CartProduct {
  const CartProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.total,
    required this.discountPercentage,
    required this.discountedTotal,
    required this.thumbnail,
  });

  final int id;
  final String title;
  final double price;
  final int quantity;
  final double total;
  final double discountPercentage;
  final double discountedTotal;
  final String thumbnail;

  factory CartProduct.fromJson(Map<String, dynamic> json) => CartProduct(
        id: json['id'] as int,
        title: json['title'] as String,
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'] as int,
        total: (json['total'] as num).toDouble(),
        discountPercentage: (json['discountPercentage'] as num).toDouble(),
        discountedTotal:
            ((json['discountedTotal'] ?? json['discountedPrice']) as num)
                .toDouble(),
        thumbnail: json['thumbnail'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'quantity': quantity,
        'total': total,
        'discountPercentage': discountPercentage,
        'discountedTotal': discountedTotal,
        'thumbnail': thumbnail,
      };
}
