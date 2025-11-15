class Typemodel {
  final String id;
  final String name;
  final String image;
  Typemodel({required this.image, required this.name, required this.id});
  factory Typemodel.fromMap(Map<String, dynamic> data, String docId) {
    return Typemodel(
      image: data['image'] ?? '',
      name: data['name'] ?? '',
      id: docId,
    );
  }
}
