import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- Banner ----------
              Stack(
                children: [
                  SizedBox(
                    height: size.height * 0.35,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/head.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: size.height * 0.35,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 70,
                    right: 20,
                    child: const Text(
                      "Buy and Sell Used Cars\nDirectly – Safely and Seamlessly",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 20,
                    right: 20,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text(
                              "Sell Your Car",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Colors.redAccent,
                                width: 2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text(
                              "Find Your Car",
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "How It Works",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              // ---------- How It Works ----------
              const HowItWorksSection(),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 30,
                  runSpacing: 30,
                  children: [
                    BrandLogo(imagePath: "assets/images/img6.png"),
                    BrandLogo(imagePath: "assets/images/img4.png"),
                    BrandLogo(imagePath: "assets/images/img5.png"),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "Benefits",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Expanded(
                      child: BenefitItem(
                        imagePath: "assets/images/img7.png",
                        label: "Peer to Peer",
                      ),
                    ),
                    Expanded(
                      child: BenefitItem(
                        imagePath: "assets/images/img8.png",
                        label: "Escrow Secured Payments",
                      ),
                    ),
                    Expanded(
                      child: BenefitItem(
                        imagePath: "assets/images/img10.png",
                        label: "AI TrustScore",
                      ),
                    ),
                    Expanded(
                      child: BenefitItem(
                        imagePath: "assets/images/img8.png",
                        label: "Verified Seller Profiles",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "Explore Car By Popular Brands",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 45),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 25,
                  children: [
                    PopularBrandItem(
                      imagePath: "assets/images/b8.png",
                      brandName: "Maruti Suzuki",
                      carCount: "220+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b1.png",
                      brandName: "Hyundai",
                      carCount: "120+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b2.png",
                      brandName: "Kia",
                      carCount: "60+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b9.png",
                      brandName: "Honda",
                      carCount: "60+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b3.png",
                      brandName: "Tata",
                      carCount: "60+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b4.png",
                      brandName: "Ford",
                      carCount: "130+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b10.png",
                      brandName: "Mahindra",
                      carCount: "20+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b5.png",
                      brandName: "Volkswagen",
                      carCount: "100+ Cars",
                      onTap: () {},
                    ),
                    PopularBrandItem(
                      imagePath: "assets/images/b6.png",
                      brandName: "Renault",
                      carCount: "20+ Cars",
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              const VipToggleBar(),

              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Explore All Vehicles",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Navigate to full vehicle listing
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            6,
                          ), // slight curve
                          border: Border.all(color: Colors.black12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              "View all",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              Icons.chevron_right,
                              size: 20,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    VehicleCard(
                      imagePath: "assets/images/exp1.png",
                      name: "Tesla Model S",
                      price: "₹65,00,000",
                      description: "Electric performance sedan",
                      onStarTap: () {},
                    ),
                    VehicleCard(
                      imagePath: "assets/images/exp2.png",
                      name: "Sporty Convertible",
                      price: "₹65,00,000",
                      description: "Sporty premium convertible",
                      onStarTap: () {},
                    ),
                    VehicleCard(
                      imagePath: "assets/images/exp3.png",
                      name: "Audi e-tron",
                      price: "₹70,00,000",
                      description: "Luxury electric SUV",
                      onStarTap: () {},
                    ),
                    // Add more vehicles as needed
                  ],
                ),
              ),
              //----popular cars section----
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Popular Cars",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: Navigate to full car listing
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.black12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: const [
                            Text(
                              "View all",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.chevron_right,
                              size: 18,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    PopularCarCard(
                      imagePath: "assets/images/p1.png",
                      name: "2018 LEXUS RX350L",
                      variant: "LUXURY",
                      mileage: "45,500 km",
                      transmission: "Automatic",
                      price: "₹61,990",
                      emi: "₹304/week",
                      onLikeTap: () {
                        // TODO: Handle like
                      },
                    ),
                    PopularCarCard(
                      imagePath: "assets/images/p2.png",
                      name: "2019 TOYOTA RAV4",
                      variant: "GX (2WD) HYBRID NAV",
                      mileage: "42,990 km",
                      transmission: "Automatic",
                      price: "₹42,990",
                      emi: "₹304/week",
                      onLikeTap: () {
                        // TODO: Handle like
                      },
                    ),
                    PopularCarCard(
                      imagePath: "assets/images/p2.png",
                      name: "2020 TOYOTA RAV4",
                      variant: "EXCEED",
                      mileage: "39,850 km",
                      transmission: "Automatic",
                      price: "₹55,990",
                      emi: "—",
                      onLikeTap: () {
                        // TODO: Handle like
                      },
                    ),
                  ],
                ),
              ),
              //-------car action section--------
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CarActionBox(
                    backgroundColor: const Color(0xFFD6ECFF),
                    title: "Are You Looking For a Car?",
                    description:
                        "We are committed to providing our customers with exceptional services.",
                    buttonColor: const Color(0xFF007BFF),
                    buttonTextColor: Colors.white,
                    iconPath: "assets/images/cs1.png", // ✅ your uploaded image
                    onTap: () {
                      // TODO: Navigate to car buying flow
                    },
                  ),
                  CarActionBox(
                    backgroundColor: const Color(0xFFFFE3E3),
                    title: "Do You Want to Sell a Car?",
                    description:
                        "We are committed to providing our customers with exceptional services.",
                    buttonColor: Colors.black,
                    buttonTextColor: Colors.white,
                    iconPath: "assets/images/cs2.png", // ✅ your uploaded image
                    onTap: () {
                      // TODO: Navigate to car selling flow
                    },
                  ),
                ],
              ),

              //-------banners -------
              // const SizedBox(height: 30),
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 20),
              //   child: Text(
              //     "Recommendation Car",
              //     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              //   ),
              // ),
              // const SizedBox(height: 10),
              // SizedBox(
              //   height: 560, // Adjust based on card height × rows
              //   child: GridView.count(
              //     crossAxisCount: 3, // ✅ 3 cards per row
              //     crossAxisSpacing: 12,
              //     mainAxisSpacing: 12,
              //     shrinkWrap: true,
              //     physics:
              //         const NeverScrollableScrollPhysics(), // prevents scroll inside grid
              //     children: [
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc2.png",
              //         name: "2018 LEXUS RX350L LUXURY",
              //         price: "€61,990",
              //         mileage: "95,734KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc3.png",
              //         name: "2020 MITSUBISHI PAJERO EXCEED (4X4)",
              //         price: "€55,990",
              //         mileage: "89,000KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc4.png",
              //         name: "2019 TOYOTA RAV4 GX HYBRID NAV",
              //         price: "€42,990",
              //         mileage: "65,000KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc5.png",
              //         name: "2018 LEXUS RX350L LUXURY",
              //         price: "€61,990",
              //         mileage: "95,734KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc6.png",
              //         name: "2019 TOYOTA RAV4 GX HYBRID NAV",
              //         price: "€42,990",
              //         mileage: "65,000KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //       RecommendationCarCard(
              //         imagePath: "assets/images/rc7.png",
              //         name: "2018 LEXUS RX350L LUXURY",
              //         price: "€70,790",
              //         mileage: "72,000KM driven",
              //         transmission: "Automatic",
              //         onLikeTap: () {},
              //       ),
              //     ],
              //   ),
              // ),
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 30,
                    horizontal: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Recommendation Car",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 15),

                      GridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 124 / 143,
                        children: [
                          RecommendationCarCard(
                            imagePath: "assets/images/rc2.png",
                            name: "2018 LEXUS RX350L LUXURY",
                            price: "€61,990",
                            mileage: "95,734KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                          RecommendationCarCard(
                            imagePath: "assets/images/rc3.png",
                            name: "2020 MITSUBISHI PAJERO EXCEED (4X4)",
                            price: "€55,990",
                            mileage: "89,000KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                          RecommendationCarCard(
                            imagePath: "assets/images/rc4.png",
                            name: "2019 TOYOTA RAV4 GX HYBRID NAV",
                            price: "€42,990",
                            mileage: "65,000KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                          RecommendationCarCard(
                            imagePath: "assets/images/rc5.png",
                            name: "2018 LEXUS RX350L LUXURY",
                            price: "€61,990",
                            mileage: "95,734KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                          RecommendationCarCard(
                            imagePath: "assets/images/rc6.png",
                            name: "2019 TOYOTA RAV4 GX HYBRID NAV",
                            price: "€42,990",
                            mileage: "65,000KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                          RecommendationCarCard(
                            imagePath: "assets/images/rc7.png",
                            name: "2018 LEXUS RX350L LUXURY",
                            price: "€70,790",
                            mileage: "72,000KM driven",
                            transmission: "Automatic",
                            onLikeTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),
              const CarNewsBanner(),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HOW IT WORKS SECTION ==================

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: const Color(0xFFFFE6F0), // Light pink background
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // Responsive layout with Wrap
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: 20,
            runSpacing: 25,
            children: const [
              HowItWorksItem(
                imagePath: "assets/images/img2.png",
                label: "Search Cars",
              ),
              HowItWorksItem(
                imagePath: "assets/images/img1.png",
                label: "Book Visit / Buy Now",
              ),
              HowItWorksItem(
                imagePath: "assets/images/img3.png",
                label: "Pay via Escrow",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HowItWorksItem extends StatelessWidget {
  final String imagePath;
  final String label;

  const HowItWorksItem({
    super.key,
    required this.imagePath,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120, // fixed width for equal alignment
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(imagePath, height: 40, width: 40, fit: BoxFit.contain),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class BrandLogo extends StatelessWidget {
  final String imagePath;
  const BrandLogo({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: handle tap (e.g., navigate to brand page)
      },
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(imagePath, height: 40, fit: BoxFit.contain),
    );
  }
}

//------ benifits section--------
class BenefitItem extends StatelessWidget {
  final String imagePath;
  final String label;

  const BenefitItem({super.key, required this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 140,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.amber, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(imagePath, height: 40, width: 40, fit: BoxFit.contain),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//-------brand items section--------
class PopularBrandItem extends StatelessWidget {
  final String imagePath;
  final String brandName;
  final String carCount;
  final VoidCallback onTap;

  const PopularBrandItem({
    super.key,
    required this.imagePath,
    required this.brandName,
    required this.carCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.black12,
            width: 1.5,
          ), // light black border
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(imagePath, height: 40, fit: BoxFit.contain),
            const SizedBox(height: 8),
            Text(
              brandName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            Text(
              carCount,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

//-------vip toggle button--------
class VipToggleBar extends StatefulWidget {
  const VipToggleBar({super.key});

  @override
  State<VipToggleBar> createState() => _VipToggleBarState();
}

class _VipToggleBarState extends State<VipToggleBar> {
  bool isBuyerSelected = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          // Left gold line
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),

          // Center toggle buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => isBuyerSelected = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isBuyerSelected
                          ? const Color(0xFFFFD700)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "VIP Buyer",
                      style: TextStyle(
                        color: isBuyerSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => isBuyerSelected = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: !isBuyerSelected
                          ? const Color(0xFFFFD700)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "VIP Seller",
                      style: TextStyle(
                        color: !isBuyerSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right gold line
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//-------explore all vehicles section--------
class VehicleCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String price;
  final String description;
  final VoidCallback onStarTap;

  const VehicleCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.price,
    required this.description,
    required this.onStarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E), // dark card background
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Price in one row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Description + Star
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: onStarTap,
                      child: const Icon(
                        Icons.star_border,
                        color: Color.fromARGB(255, 242, 241, 240),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//------popular cars section--------
class PopularCarCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String variant;
  final String mileage;
  final String transmission;
  final String price;
  final String emi;
  final VoidCallback onLikeTap;

  const PopularCarCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.variant,
    required this.mileage,
    required this.transmission,
    required this.price,
    required this.emi,
    required this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 246, 246, 248),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            imagePath,
            height: 100,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + Like button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 17, 15, 15),
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: onLikeTap,
                      child: const Icon(
                        Icons.favorite_border,
                        color: Color.fromARGB(255, 22, 19, 19),
                        size: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "Variant: $variant",
                  style: const TextStyle(
                    color: Color.fromARGB(179, 16, 13, 13),
                    fontSize: 11,
                  ),
                ),
                Text(
                  "Mileage: $mileage",
                  style: const TextStyle(
                    color: Color.fromARGB(179, 17, 14, 14),
                    fontSize: 11,
                  ),
                ),
                Text(
                  "Transmission: $transmission",
                  style: const TextStyle(
                    color: Color.fromARGB(179, 29, 22, 22),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Price: $price",
                  style: const TextStyle(
                    color: Color.fromARGB(255, 12, 16, 14),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "EMI: $emi",
                  style: const TextStyle(color: Colors.white60, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//-------car action section--------
class CarActionBox extends StatelessWidget {
  final Color backgroundColor;
  final String title;
  final String description;
  final Color buttonColor;
  final Color buttonTextColor;
  final String iconPath;
  final VoidCallback onTap;

  const CarActionBox({
    super.key,
    required this.backgroundColor,
    required this.title,
    required this.description,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 183.2,
      height: 96.32,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12), // ✅ curved edges
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + Icon aligned horizontally
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  softWrap: true,
                ),
              ),
              Image.asset(iconPath, height: 22),
            ],
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(fontSize: 7),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: buttonColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Get Started",
                    style: TextStyle(
                      color: buttonTextColor,
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//--------recomendation cars-------
// class RecommendationCarCard extends StatelessWidget {
//   final String imagePath;
//   final String name;
//   final String price;
//   final String mileage;
//   final String transmission;
//   final VoidCallback onLikeTap;

//   const RecommendationCarCard({
//     super.key,
//     required this.imagePath,
//     required this.name,
//     required this.price,
//     required this.mileage,
//     required this.transmission,
//     required this.onLikeTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color.fromARGB(255, 253, 253, 255),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//             child: Image.asset(
//               imagePath,
//               height: 90,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         name,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Color.fromARGB(255, 12, 10, 10),
//                           fontSize: 12,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                         maxLines: 2,
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: onLikeTap,
//                       child: const Icon(
//                         Icons.favorite_border,
//                         color: Color.fromARGB(255, 19, 19, 19),
//                         size: 18,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   "Price: $price",
//                   style: const TextStyle(
//                     color: Colors.greenAccent,
//                     fontSize: 11,
//                   ),
//                 ),
//                 Text(
//                   "Mileage: $mileage",
//                   style: const TextStyle(color: Colors.black54, fontSize: 11),
//                 ),
//                 Text(
//                   "Transmission: $transmission",
//                   style: const TextStyle(color: Colors.black54, fontSize: 11),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


class RecommendationCarCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String price;
  final String mileage;
  final String transmission;
  final VoidCallback onLikeTap;

  const RecommendationCarCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.price,
    required this.mileage,
    required this.transmission,
    required this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 124,
      height: 143,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Image Section ---
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 70,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // --- Details Section ---
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 5, 6, 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Car Name + Like Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10.5,
                          color: Color(0xFF1A1A1A),
                          height: 1.1,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: onLikeTap,
                      child: const Icon(
                        Icons.favorite_border,
                        size: 14,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),

                // Price
                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xFF00B67A), // green accent from Figma
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),

                // Mileage
                const SizedBox(height: 1),
                Text(
                  mileage,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 9.5,
                    height: 1.1,
                  ),
                ),

                // Transmission
                const SizedBox(height: 1),
                Text(
                  transmission,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 9.5,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CarNewsBanner extends StatelessWidget {
  const CarNewsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      height: 130,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: AssetImage(
            'assets/images/eb1.png',
          ), // 👈 your banner image
          fit: BoxFit.cover,
          alignment: Alignment.centerRight,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.7), Colors.transparent],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        alignment: Alignment.centerRight,
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "CAR NEWS",
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "More than 5000 car owners are selling and\nactively ranked on Topcar. Register become our\npartner today to increase your monthly income.",
              style: TextStyle(color: Colors.white, fontSize: 9.5, height: 1.3),
            ),
          ],
        ),
      ),
    );
  }
}
