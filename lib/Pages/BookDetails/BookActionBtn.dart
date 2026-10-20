import 'package:book_hub/Config/Colors.dart';
import 'package:book_hub/Pages/BookPages/BookPages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookActionBtn extends StatelessWidget {
  final String bookurl;

  const BookActionBtn({super.key, required this.bookurl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          Get.to(BookPages(
            bookUrl: bookurl,
          ));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book,
              color: Colors.white,
              size: 30,
            ),
            SizedBox(
              width: 15,
            ),
            Text(
              "READ BOOK",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.background,
                    letterSpacing: 1.5,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
