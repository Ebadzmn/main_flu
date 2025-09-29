import 'package:main_flu/data/model/onboard_model.dart';
import 'package:main_flu/domain/entities/onboard_entities.dart';

class OnboardLocalData {
  static List<OnboardEntities> getOnboard() {
    return [
     OnboardEntities(
    title: "Welcome",
    subtitle: "Choose your preferred theme",
    image: "assets/images/onboard1.png",
    options: ["Light Mode", "Dark Mode", "System Default"],
  ),
  OnboardEntities(
    title: "Notifications",
    subtitle: "Select how you want to receive updates",
    image: "assets/images/onboard2.png",
    options: ["Email", "SMS", "Push Notification"],
  ),
  OnboardEntities(
    title: "Get Started",
    subtitle: "Pick your favorite category to begin",
    image: "assets/images/onboard3.png",
    options: ["Travel", "Food", "Sports"],
  ),
     ];
  }
}


