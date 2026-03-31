import 'package:flutter/material.dart';

class Exe3 extends StatelessWidget {
  const Exe3({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductListPage();
  }
}


/// ================== APP ==================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductListPage(),
    );
  }
}

/// ================== MODEL ==================
class HotelModel {
  final String name;
  final String image;
  final double rating;
  final int reviews;
  final String location;
  final String roomInfo;
  final String price;
  final bool breakfast;
  final int stars;

  HotelModel({
    required this.name,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.location,
    required this.roomInfo,
    required this.price,
    this.breakfast = false,
     this.stars = 0,
  });
}

/// DATA 
final List<HotelModel> hotels = [
  HotelModel(
    name: 'EMM Hotel Hue',
    image:'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjP2Y7vwKciQ631RktudmBOgm567DCDbpQgQ&s',
    rating: 9.1,
    reviews: 677,
    location: 'Huế · Cách bạn 300m',
    roomInfo: '1 phòng khách sạn · 1 giường đôi',
    price: 'US\$38',
    breakfast: true,
    stars: 4,
  ),
  HotelModel(
    name: 'LittleBloom homestay',
    image:'data:image/jpeg;base64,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',
    rating: 10,
    reviews: 4,
    location: 'Thôn Trường Giang · 300m',
    roomInfo: '1 phòng riêng · 1 giường',
    price: 'US\$15',
  ),
  HotelModel(
    name: 'LittleBloom homestay',
    image:'data:image/jpeg;base64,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',
    rating: 10,
    reviews: 4,
    location: 'Thôn Trường Giang · 300m',
    roomInfo: '1 phòng riêng · 1 giường',
    price: 'US\$15',
  ),
  HotelModel(
    name: 'LittleBloom homestay',
    image:'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjP2Y7vwKciQ631RktudmBOgm567DCDbpQgQ&s',
    rating: 10,
    reviews: 4,
    location: 'Thôn Trường Giang · 300m',
    roomInfo: '1 phòng riêng · 1 giường',
    price: 'US\$15',
  ),
];

/// ================== PAGE ==================
class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xung quanh vị trí hiện tại'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          return HotelItem(hotel: hotels[index]);
        },
      ),
    );
  }
}

/// ================== ITEM WIDGET ==================
class HotelItem extends StatefulWidget {
  final HotelModel hotel;

  const HotelItem({super.key, required this.hotel});

  @override
  State<HotelItem> createState() => _HotelItemState();
}

class _HotelItemState extends State<HotelItem> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Stack(
        children: [
          /// ===== CARD =====
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                )
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ===== IMAGE =====
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.hotel.image,
                        width: 140,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),

                    /// Breakfast label
                    if (widget.hotel.breakfast)
                      Positioned(
                        top: 0,
                        left: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Bao bữa sáng',
                            style: TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(width: 10),

                /// ===== INFO =====
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Name
                      Text(
                        widget.hotel.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),
                      ///  Stars
if (widget.hotel.stars > 0)
  Row(
    children: List.generate(
      widget.hotel.stars,
      (index) => const Icon(
        Icons.star,
        color: Colors.orange,
        size: 16,
      ),
    ),
  ),

const SizedBox(height: 6),

                      /// Rating
                      Row(
                        
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              widget.hotel.rating.toString(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'Tuyệt hảo',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(' · ${widget.hotel.reviews} đánh giá'),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// Location
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              widget.hotel.location,
                              style:
                                  const TextStyle(color: Colors.grey),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// Room info (RichText)
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(color: Colors.black),
                          children: [
                            const TextSpan(
                              text: '1 phòng riêng: ',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: widget.hotel.roomInfo),
                          ],
                        ),
                      ),

                      const SizedBox(height: 6),

                      /// Price
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          widget.hotel.price,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),

                      const SizedBox(height: 4),

                      /// Red text
                      const Text(
                        'Chỉ còn 1 căn với giá này trên Booking.com',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        '✓ Không cần thanh toán trước',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// ===== HEART ICON =====
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isFavorite = !isFavorite;
                });
              },
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.black,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
