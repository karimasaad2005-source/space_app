import 'package:flutter/material.dart';
import 'package:space_app/consts/app_strings.dart';
import 'package:space_app/models/plants.dart';
import 'package:space_app/screens/details_screen.dart';
import 'package:space_app/widgets/title_widget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController = PageController(initialPage: 0);
  int index = 0;
  @override
  void initState() {
    super.initState();
    pageController.addListener(_listenOnPageChange);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            TitleWidget(),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Image.asset(Plant.planets[index % 9].image),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (pageController.page!.toInt() == 0) {
                        return;
                      }
                      pageController.animateToPage(
                        pageController.page!.toInt() - 1,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInSine,
                      );
                    },
                    style: ElevatedButton.styleFrom(shape: CircleBorder()),
                    child: Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      Plant.planets[index].name,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      pageController.animateToPage(
                        pageController.page!.toInt() + 1,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInSine,
                      );
                    },
                    style: ElevatedButton.styleFrom(shape: CircleBorder()),
                    child: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    DetailsScreen.routeName,
                    arguments: Plant.planets[index],
                  );
                },
                child: Row(
                  children: [
                    Text(
                      '${AppStrings.explore}     ${Plant.planets[index].name}',
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _listenOnPageChange() {
    if (pageController.page! % 1 == 0) {
      index = pageController.page!.toInt() % 9;
      setState(() {});
    }
  }
}
