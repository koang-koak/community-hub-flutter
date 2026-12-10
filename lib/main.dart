import 'package:flutter/material.dart';

void main() {
  runApp(const CommunityHubApp());
}

class Listing {
  final String name;
  final String category;
  final String location;
  final String description;
  final String? phoneNumber;
  final double rating;

  const Listing({
    required this.name,
    required this.category,
    required this.location,
    required this.description,
    this.phoneNumber,
    required this.rating,
  });
}

const List<Listing> sampleListings = [
  Listing(
    name: 'Ekai Fresh Fish Stall',
    category: 'Food',
    location: 'Kalokol Market',
    description: 'Fresh fish and local produce from the lakeside.',
    phoneNumber: '+254 700 123 456',
    rating: 4.8,
  ),
  Listing(
    name: 'Nakiru Tailoring Services',
    category: 'Clothing',
    location: 'Community Centre',
    description: 'Clothing repairs, alterations, and custom tailoring.',
    phoneNumber: '+254 711 234 567',
    rating: 4.6,
  ),
  Listing(
    name: 'Community Health Pharmacy',
    category: 'Health',
    location: 'Main Street',
    description: 'Everyday health essentials and friendly service.',
    rating: 4.5,
  ),
  Listing(
    name: 'Lakeside Phone Repairs',
    category: 'Technology',
    location: 'Kalokol Market',
    description: 'Mobile phone troubleshooting and repairs.',
    phoneNumber: '+254 722 345 678',
    rating: 4.7,
  ),
];

class CommunityHubApp extends StatelessWidget {
  const CommunityHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Community Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF167D70),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF167D70),
        foregroundColor: Colors.white,
        title: const Text(
          'Community Hub',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const WelcomeHeader(),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Local businesses',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF18332F),
                      ),
                ),
                Text(
                  '${sampleListings.length} listed',
                  style: const TextStyle(
                    color: Color(0xFF64736F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...sampleListings.map(
              (listing) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: BusinessListingCard(listing: listing),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F1ED),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.groups_rounded, size: 34, color: Color(0xFF167D70)),
          SizedBox(height: 12),
          Text(
            'Discover your community',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF18332F),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Find local services, shops, and people supporting our neighbourhood.',
            style: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFF49615C),
            ),
          ),
        ],
      ),
    );
  }
}

class BusinessListingCard extends StatelessWidget {
  final Listing listing;

  const BusinessListingCard({super.key, required this.listing});

  IconData get categoryIcon {
    switch (listing.category.toLowerCase()) {
      case 'food':
        return Icons.restaurant_rounded;
      case 'clothing':
        return Icons.checkroom_rounded;
      case 'health':
        return Icons.local_pharmacy_rounded;
      case 'technology':
        return Icons.phone_android_rounded;
      case 'transport':
        return Icons.two_wheeler_rounded;
      default:
        return Icons.storefront_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final phone = listing.phoneNumber ?? 'Phone not available';

    return Card(
      elevation: 1,
      color: Colors.white,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE4EBE8)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F1ED),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(categoryIcon, color: const Color(0xFF167D70)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF18332F),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    listing.category,
                    style: const TextStyle(
                      color: Color(0xFF167D70),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    listing.description,
                    style: const TextStyle(
                      color: Color(0xFF586A66),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 16, color: Color(0xFF71817D)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          listing.location,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF71817D),
                          ),
                        ),
                      ),
                      const Icon(Icons.star_rounded,
                          size: 16, color: Color(0xFFE4A72C)),
                      const SizedBox(width: 3),
                      Text(
                        listing.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined,
                          size: 15, color: Color(0xFF71817D)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          phone,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF71817D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
