import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/* ================= ROOT ================= */

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;
  bool isArabic = false;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  void toggleLanguage() {
    setState(() {
      isArabic = !isArabic;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.orange,
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.orange,
        useMaterial3: true,
      ),

      home: SplashScreen(
        toggleTheme: toggleTheme,
        isDark: isDark,
        isArabic: isArabic,
        toggleLanguage: toggleLanguage,
      ),
    );
  }
}

/* ================= SPLASH ================= */

class SplashScreen extends StatefulWidget {
  final Function() toggleTheme;
  final bool isDark;
  final bool isArabic;
  final Function() toggleLanguage;

  SplashScreen({
    required this.toggleTheme,
    required this.isDark,
    required this.isArabic,
    required this.toggleLanguage,
  });

  @override
  State<SplashScreen> createState() => _SplashState();
}

class _SplashState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => OnboardingScreen(
            toggleTheme: widget.toggleTheme,
            isDark: widget.isDark,
            isArabic: widget.isArabic,
            toggleLanguage: widget.toggleLanguage,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Icon(Icons.fastfood, size: 100, color: Colors.orange),
      ),
    );
  }
}

/* ================= ONBOARDING ================= */

class OnboardingScreen extends StatefulWidget {
  final Function() toggleTheme;
  final bool isDark;
  final bool isArabic;
  final Function() toggleLanguage;

  OnboardingScreen({
    required this.toggleTheme,
    required this.isDark,
    required this.isArabic,
    required this.toggleLanguage,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingState();
}

class _OnboardingState extends State<OnboardingScreen> {
  PageController controller = PageController();
  int page = 0;

  void next() {
    if (page < 2) {
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(
            toggleTheme: widget.toggleTheme,
            isArabic: widget.isArabic,
            toggleLanguage: widget.toggleLanguage,
          ),
        ),
      );
    }
  }

  Widget buildPage(String img, String title, String desc) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(img, height: 220),
        SizedBox(height: 20),
        Text(title,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Text(desc, textAlign: TextAlign.center),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        onPageChanged: (i) => setState(() => page = i),
        children: [
          buildPage(
            "https://images.unsplash.com/photo-1550547660-d9450f859349?w=800",
            widget.isArabic ? "أكل لذيذ" : "Food",
            widget.isArabic ? "اطلب بسهولة" : "Order easily",
          ),
          buildPage(
            "https://images.unsplash.com/photo-1550317138-10000687a72b?w=800",
            widget.isArabic ? "توصيل سريع" : "Fast Delivery",
            widget.isArabic ? "في دقائق" : "In minutes",
          ),
          buildPage(
            "https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800",
            widget.isArabic ? "استمتع" : "Enjoy",
            widget.isArabic ? "طعام رائع" : "Great food",
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: next,
          child: Text(page == 2
              ? (widget.isArabic ? "ابدأ" : "Start")
              : (widget.isArabic ? "التالي" : "Next")),
        ),
      ),
    );
  }
}

/* ================= LOGIN ================= */

class LoginScreen extends StatefulWidget {
  final Function() toggleTheme;
  final bool isArabic;
  final Function() toggleLanguage;

  LoginScreen({
    required this.toggleTheme,
    required this.isArabic,
    required this.toggleLanguage,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool hide = true;

  void login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainScreen(
          toggleTheme: widget.toggleTheme,
          isArabic: widget.isArabic,
          toggleLanguage: widget.toggleLanguage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange, Colors.deepOrange],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock, size: 70, color: Colors.orange),
                  SizedBox(height: 10),
                  Text(widget.isArabic ? "تسجيل الدخول" : "Login",
                      style: TextStyle(fontSize: 22)),

                  SizedBox(height: 15),

                  TextField(
                    controller: email,
                    decoration: InputDecoration(hintText: "Email"),
                  ),

                  SizedBox(height: 10),

                  TextField(
                    controller: password,
                    obscureText: hide,
                    decoration: InputDecoration(hintText: "Password"),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: login,
                    child: Text("LOGIN"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= MAIN ================= */

class MainScreen extends StatefulWidget {
  final Function() toggleTheme;
  final bool isArabic;
  final Function() toggleLanguage;

  MainScreen({
    required this.toggleTheme,
    required this.isArabic,
    required this.toggleLanguage,
  });

  @override
  State<MainScreen> createState() => _MainState();
}

class _MainState extends State<MainScreen> {
  int index = 0;

  final products = [
    {
      "name": "Coffee",
      "price": "\$10",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=800"
    },
    {
      "name": "Burger",
      "price": "\$15",
      "image":
          "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800"
    },
    {
      "name": "Pizza",
      "price": "\$20",
      "image":
          "https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [home(), fav(), cart()];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.orange,
        title: Text(
          "🍔 Food App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.language),
            onPressed: widget.toggleLanguage,
          ),
          IconButton(
            icon: Icon(Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),

      body: pages[index],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          child: BottomNavigationBar(
            currentIndex: index,
            onTap: (i) => setState(() => index = i),
            selectedItemColor: Colors.orange,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.favorite), label: "Fav"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart), label: "Cart"),
            ],
          ),
        ),
      ),
    );
  }

  /* ================= HOME UI ================= */

  Widget home() {
    return ListView(
      padding: EdgeInsets.all(15),
      children: [
        Text(
          "🔥 Popular Foods",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 15),

        ...products.map((item) {
          return Container(
            margin: EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    item["image"]!,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["name"]!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            item["price"]!,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Icon(Icons.favorite_border, color: Colors.red),
                          SizedBox(width: 10),
                          Icon(Icons.add_shopping_cart,
                              color: Colors.orange),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        })
      ],
    );
  }

  Widget fav() => Center(
        child: Text("❤️ Favorites",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );

  Widget cart() => Center(
        child: Text("🛒 Cart",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );
}