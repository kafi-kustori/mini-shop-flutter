class Products {
  final int id;
  final String name;
  final String desc;
  final String detail;
  final String image;
  final int price;

  Products({
    required this.id,
    required this.name,
    required this.desc,
    required this.detail,
    required this.image,
    required this.price,
  });

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      id: json['id'],
      name: json['name'],
      desc: json['desc'],
      detail: json['detail'],
      image: json['image'],
      price: json['price'],
    );
  }
}

class ProductModel {
  static List<Products> items = [];

  Products getById(int id) =>
      items.firstWhere((item) => item.id == id);

  Products getByPosition(int pos) => items[pos];
}