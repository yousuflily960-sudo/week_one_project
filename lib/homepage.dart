import 'package:flutter/material.dart';
import 'package:project_week_one/login.dart';
import 'package:project_week_one/repositories/auth_repository.dart';

class HomePage extends StatelessWidget {
  final String name;

  const HomePage({
    super.key,
    required this.name,
  });

  Future<void> _logout(BuildContext context) async {
    await AuthRepository().logout();

    if (!context.mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const Loginview(),
      ),
    );
  }

  final List<Map<String, dynamic>> products = const [
    {
      "name": "Caramel Macchiato",
      "price": "\$4.50",
      "image": "lib/assets/images/home1.png",
    },
    {
      "name": "Espresso",
      "price": "\$3.25",
      "image": "lib/assets/images/home2.png",
    },
    {
      "name": "Iced Latte",
      "price": "\$5.00",
      "image": "lib/assets/images/home3.png",
    },
    {
      "name": "Almond Croissant",
      "price": "\$4.75",
      "image": "lib/assets/images/home4.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F5F2),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.brown.shade200,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good morning,',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),

                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () => _logout(context),
                    icon: const Icon(Icons.logout),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final item = products[index];

                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: .1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(20),
                              child: Image.asset(
                                item["image"],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            item["name"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item["price"],
                                style: TextStyle(
                                  color: Colors.brown.shade700,
                                  fontWeight:
                                      FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                             
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
