import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/map/map_page.dart';

class Location extends StatelessWidget {
  const Location({super.key});

  Widget _buildLocationIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Icon(icon, size: 18, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildLocationIcon(Icons.location_on),
              const SizedBox(width: 10),
              const Flexible(
                child: Text(
                  '28 Phan Phú Tiên, P.10, Quận 5, TP.HCM',
                  softWrap: true,
                  overflow: TextOverflow.visible,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildLocationIcon(Icons.my_location_sharp),
              const SizedBox(width: 10),
              const Text(
                '56,0km',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 5),
              const Flexible(
                child: Text(
                  '(Từ vị trí hiện tại)',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MapPage()),
              );
            },
            highlightColor: Colors.grey,
            splashColor: Colors.green,
            child: Row(
              children: [
                _buildLocationIcon(Icons.map_outlined),
                const SizedBox(width: 10),
                const Text(
                  'Xem đường đi',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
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
