class Placasmodel {
  final String id;
  final String url;
  final String image;
  Placasmodel({required this.image, required this.url, required this.id});
  factory Placasmodel.fromMap(Map<String, dynamic> data, String docId) {
    return Placasmodel(
      image: data['image'] ?? '',
      url: data['name'] ?? '',
      id: docId,
    );
  }
}
