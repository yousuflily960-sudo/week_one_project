import 'package:flutter/material.dart';
import 'package:project_week_one/login.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final PageController _pageController = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": "lib/assets/images/coffee1.png",
      "title": "Choose Your Favorite Blend",
      "body":
          "Discover rich flavors and find the perfect coffee blend for every mood.",
    },
    {
      "image":
          "/Users/lilyanyousuf/Desktop/project/project_week_one/lib/assets/images/delivered.png",
      "title": "Lightning Fast Delivery To Your Door",
      "body":
          "Fresh coffee delivered quickly and conveniently whenever you need it.",
    },
    {
      "image": "lib/assets/images/coffee3.png",
      "title": "Enjoy Every Sip",
      "body":
          "Relax and savor every cup made from carefully selected coffee beans.",
    },
  ];
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (var item in onboardingData) {
        precacheImage(AssetImage(item["image"]!), context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,

        title: Row(
          children: [
            Image.asset(
              'lib/assets/images/sidelogo.png',
              height: 40,
              width: 40,
            ),
            const SizedBox(width: 8),
            const Text(
              'Brew & Go',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Loginview()),
              );
            },
            child: const Text(
              'Skip',
              style: TextStyle(color: Color.fromARGB(255, 120, 124, 129)),
            ),
          ),
        ],
      ),

      body: 
      Container(
  decoration: BoxDecoration(
    color: Colors.white,
  ),
      child: Column(
      
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,

              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              itemCount: onboardingData.length,

              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      onboardingData[index]["image"]!,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                
                    const SizedBox(height: 20),
                
                    Text(
                      onboardingData[index]["title"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                
                    const SizedBox(height: 10),
                
                    Text(
                      onboardingData[index]["body"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: List.generate(
                    onboardingData.length,
                    (index) => buildDot(index),
                  ),
                ),
            
                
              ],
            ),
          ),
              const SizedBox(height: 55,),
          Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (currentIndex == onboardingData.length - 1) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Loginview(),
                          ),
                        );
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    icon: const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                    ),
                    label: Text(
                      currentIndex == onboardingData.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 100,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  
                ),


                 const SizedBox(height: 90),

          if (currentIndex == 0) ...[
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(color: Colors.grey),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Loginview(),
                      ),
                    );
                  },
                  child: const Text(
                    "Sign In",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    ), );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 5),
      height: 10,
      width: currentIndex == index ? 25 : 10,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentIndex == index
            ? const Color.fromARGB(255, 69, 31, 3)
            : Colors.grey.shade300,
      ),
    );
  }
}
