class AppItem {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String? route;
  final String color;
  final String status;

  AppItem({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.route,
    required this.color,
    required this.status,
  });

  bool get isActive => status == 'active';

  factory AppItem.fromJson(Map<String, dynamic> json) {
    return AppItem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      route: json['route'] as String?,
      color: json['color'] as String,
      status: json['status'] as String,
    );
  }
}
