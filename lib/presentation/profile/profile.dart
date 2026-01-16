import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg', // Replace with actual profile image URL
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tên Người Dùng',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'username@example.com',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Profile Options
            Expanded(
              child: Container(
                color: Colors.grey[300], // Background color for options
                child: ListView(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      color: Colors.white,
                      child: Column(
                        children: [
                          ProfileOption(
                            icon: Icons.payment,
                            title: 'Thanh toán',
                            onTap: () {},
                          ),
                          ProfileOption(
                            icon: Icons.card_giftcard,
                            title: 'Tiền thưởng',
                            onTap: () {},
                          ),
                          ProfileOption(
                            icon: Icons.wallet_giftcard,
                            title: 'Ví voucher',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                    Container(
                      color: Colors.white,
                      margin: const EdgeInsets.only(top: 10),
                      child: Column(
                        children: [
                          ProfileOption(
                            icon: Icons.group_add,
                            title: 'Mời bạn bè',
                            onTap: () {},
                          ),
                          ProfileOption(
                            icon: Icons.policy,
                            title: 'Chính sách quy định',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                    Container(
                      color: Colors.white,
                      margin: const EdgeInsets.only(top: 10),
                      child: Column(
                        children: [
                          ProfileOption(
                            icon: Icons.settings,
                            title: 'Cài đặt ứng dụng',
                            onTap: () {},
                          ),
                          ProfileOption(
                            icon: Icons.logout,
                            title: 'Đăng xuất',
                            onTap: () {},
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const ProfileOption({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
          30), // Đảm bảo hiệu ứng ripple nằm trong vòng tròn
      child: Container(
        margin: const EdgeInsets.only(top: 15, right: 15, left: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
