class Categoriesmodel {
  final String id;
  final String name;
  final String image;
  Categoriesmodel({required this.image, required this.name, required this.id});
  factory Categoriesmodel.fromMap(Map<String, dynamic> data, String docId) {
    return Categoriesmodel(
      image: data['image'] ?? '',
      name: data['name'] ?? '',
      id: docId,
    );
  }
}
