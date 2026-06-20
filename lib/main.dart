import 'package:flutter/material.dart';

void main() {
  runApp(const RentalMobilApp());
}

class RentalMobilApp extends StatelessWidget {
  const RentalMobilApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rental Mobil',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Car {
  final String name;
  final double rating;
  final int capacity;
  final String transmission;
  final String fuelType;
  final double pricePerDay;
  final bool isAvailable;
  final Color color;
  final String? imageUrl;

  Car({
    required this.name,
    required this.rating,
    required this.capacity,
    required this.transmission,
    required this.fuelType,
    required this.pricePerDay,
    required this.isAvailable,
    required this.color,
    this.imageUrl,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Car> cars = [
    Car(
      name: 'Alphard',
      rating: 4.8,
      capacity: 7,
      transmission: 'Manual',
      fuelType: 'Bensin',
      pricePerDay: 750000,
      isAvailable: true,
      color: const Color.fromARGB(255, 112, 125, 135),
      imageUrl: 'https://i.pinimg.com/736x/97/cf/67/97cf672b43628a40616459121baad8bb.jpg',
    ),
    Car(
      name: 'McLaren GT',
      rating: 4.9,
      capacity: 2,
      transmission: 'Automatic',
      fuelType: 'Bensin',
      pricePerDay: 1150000,
      isAvailable: false,
      color: const Color.fromARGB(255, 245, 151, 217),
      imageUrl: 'https://i.pinimg.com/1200x/f0/ab/39/f0ab391319c2eb64793207c89fc3525e.jpg',
    ),
    Car(
      name: 'Tesla',
      rating: 4.7,
      capacity: 4,
      transmission: 'Automatic',
      fuelType: 'Bensin',
      pricePerDay: 1400000,
      isAvailable: true,
      color: const Color.fromARGB(255, 52, 50, 50),
      imageUrl: 'https://i.pinimg.com/1200x/6e/48/0c/6e480c802b7601d40322e850cffabcdf.jpg',
    ),
    Car(
      name: 'PORCHE',
      rating: 4.9,
      capacity: 4,
      transmission: 'Automatic',
      fuelType: 'Diesel',
      pricePerDay: 1504000,
      isAvailable: true,
      color: Colors.black,
      imageUrl: 'https://i.pinimg.com/1200x/9c/ff/e9/9cffe9b41a0b07ad504d652281580324.jpg',
    ),
    Car(
      name: 'Rolls Royce',
      rating: 4.6,
      capacity: 6,
      transmission: 'Manual',
      fuelType: 'Bensin',
      pricePerDay: 3000000,
      isAvailable: false,
      color: const Color.fromARGB(255, 190, 176, 50),
      imageUrl: 'https://i.pinimg.com/736x/9a/05/ea/9a05ea846d9e0e058a09ff2c6ddf4ec2.jpg',
    ),
    Car(
      name: 'Wuling',
      rating: 4.5,
      capacity: 4,
      transmission: 'Manual',
      fuelType: 'Bensin',
      pricePerDay: 450000,
      isAvailable: true,
      color: const Color.fromARGB(255, 68, 219, 232),
      imageUrl: 'https://i.pinimg.com/1200x/9a/e5/44/9ae5441e4c1fad0d8d17b80534436c74.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 228, 172, 221),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 230, 189, 237),
        title: const Text(
          'Rental Mobil',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return CarCard(car: cars[index]);
        },
      ),
    );
  }
}

class CarCard extends StatefulWidget {
  final Car car;

  const CarCard({Key? key, required this.car}) : super(key: key);

  @override
  State<CarCard> createState() => _CarCardState();
}

class _CarCardState extends State<CarCard> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(_isHovered ? 0.15 : 0.08),
                blurRadius: _isHovered ? 20 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.car.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 18),
                              const SizedBox(width: 4),
                              Text(
                                widget.car.rating.toString(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: widget.car.isAvailable 
                            ? Colors.green.withOpacity(0.1) 
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: widget.car.isAvailable 
                              ? Colors.green 
                              : Colors.red,
                        ),
                      ),
                      child: Text(
                        widget.car.isAvailable ? 'Available' : 'Rented',
                        style: TextStyle(
                          color: widget.car.isAvailable 
                              ? Colors.green[700] 
                              : Colors.red[700],
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Image Section
              Container(
                height: 180,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: widget.car.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: widget.car.color.withOpacity(0.3)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: widget.car.imageUrl != null && widget.car.imageUrl!.isNotEmpty
                      ? Image.network(
                          widget.car.imageUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(
                                Icons.directions_car,
                                size: 80,
                                color: widget.car.color.withOpacity(0.6),
                              ),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        )
                      : Center(
                          child: Icon(
                            Icons.directions_car,
                            size: 80,
                            color: widget.car.color.withOpacity(0.6),
                          ),
                        ),
                ),
              ),

              // Specifications Section
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildSpecItem(
                      Icons.people,
                      '${widget.car.capacity}',
                      'Penumpang',
                    ),
                    _buildSpecItem(
                      Icons.settings,
                      widget.car.transmission,
                      'Transmisi',
                    ),
                    _buildSpecItem(
                      Icons.local_gas_station,
                      widget.car.fuelType,
                      'Bahan Bakar',
                    ),
                  ],
                ),
              ),

              // Price & Action Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Harga per hari',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Rp ${widget.car.pricePerDay.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: widget.car.isAvailable
                          ? () {
                              _showSnackBar(context);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Rent Now',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  void _showSnackBar(BuildContext context) {
    final snackBar = SnackBar(
      content: Text('Rental ${widget.car.name} berhasil!'),
      backgroundColor: Colors.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.white,
        onPressed: () {},
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}