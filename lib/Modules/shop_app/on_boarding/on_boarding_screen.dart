import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:test_app/Modules/shop_app/Login/shop_login_screen.dart';
import 'package:test_app/shared/components/components.dart';
import 'package:test_app/shared/network/local/cache_helper.dart';

class OnBordingModel {
  final String image;
  final String title;
  final String body;

  OnBordingModel({
    required this.image,
    required this.title,
    required this.body,
  });
}

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<OnBordingModel> boarding = [
    OnBordingModel(
      image: 'assets/images/onboard_1.jpg',
      title: 'Body title 1',
      body: 'Body Subtitle 1',
    ),
    OnBordingModel(
      image: 'assets/images/onboard_1.jpg',
      title: 'Body title 2',
      body: 'Body Subtitle 2',
    ),
    OnBordingModel(
      image: 'assets/images/onboard_1.jpg',
      title: 'Body title 3',
      body: 'Body Subtitle 3',
    ),
  ];
  var controllernext = PageController();
  bool isLast = false;

  void submit() {
    CacheHelper.saveData(key: 'onBoarding', value: true).then((value) {
      if (value) {
        navigatetonotreturn(context, ShopLoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [TextButton(onPressed: submit, child: Text('SKIP'))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controllernext,
                onPageChanged: (int index) {
                  if (index == boarding.length - 1) {
                    setState(() {
                      isLast = true;
                    });
                  } else {
                    setState(() {
                      isLast = false;
                    });
                  }
                },
                itemBuilder: (context, index) =>
                    onboardingbuilder(boarding[index]),
                itemCount: boarding.length,
              ),
            ),
            SizedBox(height: 80.0),
            Row(
              children: [
                SmoothPageIndicator(
                  controller: controllernext,
                  effect: CustomizableEffect(
                    dotDecoration: DotDecoration(
                      width: 24,
                      height: 12,
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(16),
                      verticalOffset: 0,
                    ),
                    activeDotDecoration: DotDecoration(
                      width: 32,
                      height: 12,
                      color: Colors.deepOrange,
                      rotationAngle: 180,
                      verticalOffset: -10,
                      borderRadius: BorderRadius.circular(24),
                      // dotBorder: DotBorder(
                      //   padding: 2,
                      //   width: 2,
                      //   color: Colors.indigo,
                    ),
                    spacing: 6.0,
                  ),
                  count: boarding.length,
                ),
                Spacer(),
                FloatingActionButton(
                  onPressed: () {
                    if (isLast) {
                      submit();
                    } else {
                      controllernext.nextPage(
                        duration: Duration(milliseconds: 900),
                        curve: Curves.fastEaseInToSlowEaseOut,
                      );
                    }
                  },
                  child: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget onboardingbuilder(OnBordingModel model) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(child: Image(image: AssetImage('${model.image}'))),

    Text('${model.title}', style: TextStyle(fontSize: 30.0)),
    SizedBox(height: 10),
    Text('${model.body}', style: TextStyle(fontSize: 14.0)),
  ],
);
