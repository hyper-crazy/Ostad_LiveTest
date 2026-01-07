class Product {
  final String id;
  final String productName;
  final String productCode;
  final String img;
  final String qty;
  final String unitPrice;
  final String totalPrice;

  Product({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  // Factory method to parse JSON data
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '',
      productName: json['ProductName'] ?? 'Unknown',
      // Convert numbers to String safely to avoid type casting errors
      productCode: json['ProductCode']?.toString() ?? 'N/A',
      img: json['Img'] ?? '',
      qty: json['Qty']?.toString() ?? '0',
      unitPrice: json['UnitPrice']?.toString() ?? '0',
      totalPrice: json['TotalPrice']?.toString() ?? '0',
    );
  }
}