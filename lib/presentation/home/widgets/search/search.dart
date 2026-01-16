import 'package:flutter/material.dart';

class HomeSearch extends StatefulWidget {
  const HomeSearch({super.key});

  @override
  State<HomeSearch> createState() => _SearchState();
}

class _SearchState extends State<HomeSearch> {
  final List<String> _dropDownItems = [
    'TP.Hồ Chí Minh',
    'Nha Trang',
    'Vũng Tàu',
  ];
  String _selectedItem = 'TP.Hồ Chí Minh';

  void _onDropDownItemSelected(String? value) {
    if (value != null) {
      setState(() {
        _selectedItem = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          const Expanded(
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Tìm kiếm món ăn, địa điểm',
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
                isDense: true,
                prefixIcon: Icon(Icons.search, color: Colors.grey),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                items: _dropDownItems.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                value: _selectedItem,
                onChanged: _onDropDownItemSelected,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
