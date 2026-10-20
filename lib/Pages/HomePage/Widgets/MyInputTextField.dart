import 'package:flutter/material.dart';

class MyInputTextField extends StatelessWidget {
  const MyInputTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Theme
            .of(context)
            .colorScheme
            .background,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 15,
          ),
          Icon(
            Icons.search,
            size: 35,
          ),
          SizedBox(
            width: 1,
          ),
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Search here ...",
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}