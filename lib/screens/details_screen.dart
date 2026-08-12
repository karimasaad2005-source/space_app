import 'package:flutter/material.dart';
import 'package:space_app/consts/app_strings.dart';
import 'package:space_app/models/plants.dart';
import 'package:space_app/widgets/app_title_bar.dart';
import 'package:space_app/widgets/plant_info.dart';

class DetailsScreen extends StatelessWidget {
  static const String routeName = "DetailsScreen";
  Plant? plant;
  DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    plant ??= ModalRoute.of(context)!.settings.arguments as Plant;
    return SafeArea(
      child: Scaffold(
        appBar: AppTitleBar(name: plant!.name, title: plant!.title),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Image.asset(plant!.image),
                ),
                Text(
                  AppStrings.about,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  plant!.about,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                PlantInfo(title: AppStrings.distanceFromSun, value: plant!.distanceFromSun),
                PlantInfo(title: AppStrings.lengthOfDay, value: plant!.lengthOfDay),
                PlantInfo(title: AppStrings.orbitalPeriod, value: plant!.orbitalPeriod),
                PlantInfo(title: AppStrings.radius, value: plant!.radius),
                PlantInfo(title: AppStrings.mass, value: plant!.mass),
                PlantInfo(title: AppStrings.gravity, value: plant!.gravity),
                PlantInfo(title: AppStrings.surfaceArea, value: plant!.surfaceArea),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
