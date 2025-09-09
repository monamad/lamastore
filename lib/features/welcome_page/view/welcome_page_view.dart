import 'package:flutter/material.dart';
import 'package:lamastore/core/routing/routes.dart';
import 'package:provider/provider.dart';
import 'package:lamastore/core/themes/text_styles.dart';
import 'package:lamastore/core/widgets/App_button.dart';
import 'package:lamastore/features/welcome_page/view/widgets/welcome_image_slider.dart';
import 'package:lamastore/features/welcome_page/view/widgets/image_dots.dart';
import 'package:lamastore/features/welcome_page/logic/image_index_provider.dart';

class WelcomePageView extends StatelessWidget {
  const WelcomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ImageIndexProvider(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                WelcomeImageSlider(),
                SizedBox(height: 20),
                Text(
                  'Start your journey today and drive home with confidence!',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.text24BoldBlack,
                ),
                SizedBox(height: 30),
                Opacity(
                  opacity: 0.7,
                  child: Text(
                    'Browse through our wide selection of new and pre-owned vehicles, compare features, and discover exclusive deals.',

                    textAlign: TextAlign.center,
                    style: AppTextStyles.text16RegularBlack,
                  ),
                ),
                SizedBox(height: 22),
                ImageDots(),
                SizedBox(height: 20),
                AppButton(
                  //isLoading: false,
                  text: 'Create Account',
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.registerRoute);
                  },
                ),
                SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.loginRoute);
                  },
                  child: Text(
                    'Aready have an account?',
                    style: AppTextStyles.text16RegularMainColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
