
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;

  final PageController pageController = PageController();

  final _gap = SizedBox(height: 8);

  // onboarding card design
  Widget onboardingCard(String image, String title, String description) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff102A27),
                    ),
                  ),

                  _gap,

                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // next page
  void nextPage() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushNamed(context, '/register');
    }
  }

  // skip page
  void skipPage() {
    pageController.animateToPage(
      2,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7FAFA),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [

              // top section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Step ${currentPage + 1} of 3',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.blueGrey,
                    ),
                  ),

                  TextButton(
                    onPressed: skipPage,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),

              _gap,

              // onboarding pages
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (value) {
                    setState(() {
                      currentPage = value;
                    });
                  },
                  children: [

                    onboardingCard(
                      'lib/assets/images/one.jpg',
                      'Daily Medicine Reminders',
                      'Keep track of morning, afternoon, and bedtime pills easily, and reorder refills with one tap.',
                    ),

                    onboardingCard(
                      'lib/assets/images/two.jpg',
                      'Doctors & Home Care',
                      'Describe symptoms to find the right doctor, join simple video calls, or book trusted nurses at home.',
                    ),

                    onboardingCard(
                      'lib/assets/images/three.jpg',
                      'Family & Emergency SOS',
                      'Keep family guardians updated automatically and reach help right away with one-tap SOS.',
                    ),

                  ],
                ),
              ),

              SizedBox(height: 16),

              // bottom section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // back button
                  if (currentPage > 0)
                    TextButton(
                      onPressed: () {
                        pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        '← Back',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    )
                  else
                    SizedBox(width: 70),

                  // page indicators
                  Row(
                    children: List.generate(3, (index) {
                      return Container(
                        margin: EdgeInsets.all(5),
                        height: 12,
                        width: currentPage == index ? 32 : 12,
                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? Colors.teal
                              : Colors.blueGrey.shade200,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    }),
                  ),

                  // next / get started button
                  ElevatedButton(
                    onPressed: nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: Colors.blue.shade700,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      currentPage == 2 ? 'Get Started →' : 'Next →',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
