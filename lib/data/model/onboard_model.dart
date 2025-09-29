import 'package:main_flu/domain/entities/onboard_entities.dart';

class OnboardModel extends OnboardEntities{
  OnboardModel({required super.title, required super.subtitle, required super.image, required super.options});

  factory OnboardModel.fromJson(Map<String , dynamic> json) {
    return OnboardModel(title: json['title'], subtitle: json['subtitle'], image: json['image'] , options: List<String>.from(json['options'] ?? []));
  }
  Map<String, dynamic> toJson() {
    return {
      'title' : title,
      'subtitle': subtitle,
      'image' : image,
      'options' : options
    };
  }
}