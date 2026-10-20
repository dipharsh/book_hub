import 'package:flutter/material.dart';

class CategoryWidgets extends StatelessWidget {
  final String btnName;
  const CategoryWidgets(
      {super.key, required this.btnName});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
        onTap: (){
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 15
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Theme.of(context).colorScheme.background,
          ),
          child: Row(
            children: [
              Text(btnName),
            ],
          ),
        ),
      ),
    );
  }
}
