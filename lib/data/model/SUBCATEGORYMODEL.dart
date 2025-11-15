class SubCategoryModel{
  final String subcatid;
  final String subcatname;
  final String catname;
  final String subcatimg;
SubCategoryModel({
    required this.catname,
  required this.subcatid,
  required this.subcatname,
  required this.subcatimg

});
  factory SubCategoryModel.fromMap(Map<String,dynamic> data,String docid){
  return
  SubCategoryModel(
      subcatid:docid ,
      catname:data['categoryname']??'',
      subcatname: data['subcategoryname']??'',
      subcatimg: data['image']??'');
  }
}
