class Categories{

  final String id;
  final String category;
  final String thumb;
  final String description;

  Categories({required this.id, required this.category, required this.thumb, required this.description});

  Categories.fromJson(Map<String, dynamic> json)
      : id = json['idCategory'],
        category = json['strCategory'],
        thumb = json['strCategoryThumb'],
        description = json['strCategoryDescription'];



}

