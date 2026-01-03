class ProductEntity {
  final int? sold;
  final String id;
  final List<String>? images;
  final String? imageCover;
  final String title;
  final String description;
  final double price;
  final String priceBeforeDiscount;
  final double totalPriceInCart;
  final int numberOfItemInCart;
  final int? ratingsQuantity;
  final double? ratingsAverage;
  const ProductEntity(
     {
    this.images,
    required this.ratingsQuantity,
    required this.ratingsAverage,
    required this.id,
    required this.imageCover,
    required this.title,
    required this.description,
    required this.price,
    required this.priceBeforeDiscount,
    this.sold,
    this.totalPriceInCart = 0,
    this.numberOfItemInCart = 0
  });

}
