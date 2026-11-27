List<String> itemNameList = [
  "Sübhanallah",
  "Elhamdülillah",
  "Allahu Ekber",
  'Kelime_i tevhit',
  'Salavat',
  'İhlas',
  'Tövbe İstiğfar',
  'Fatiha',
];
/*
List<ZikirItem> itemList = [
  ZikirItem(name: "Sübhanallah", number: 33),
  ZikirItem(name: "Elhamdülillah", number: 33),
  ZikirItem(name: "Allahu Ekber", number: 33),
];  */
List<ZikirItem> itemList = [];

class ZikirItem {
  String name;
  int number;

  ZikirItem({required this.name, required this.number});

  // jason to map

  factory ZikirItem.fromJson(Map<String, dynamic> json) =>
      ZikirItem(name: json['name'] as String, number: json['number'] as int);

  //map to json
  Map<String, dynamic> toJson() => {'name': name, 'number': number};
}
