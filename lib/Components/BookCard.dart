// BookCard.dart
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String coverUrl;
  final VoidCallback ontap;

  const BookCard({
    Key? key,
    required this.title,
    required this.coverUrl,
    required this.ontap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resized Image
            Container(
              width: 120, // Fixed width for the image
              height: 180, // Fixed height for the image
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(coverUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyText1,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
