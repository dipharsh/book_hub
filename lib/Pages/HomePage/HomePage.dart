import 'package:book_hub/Components/BookCard.dart';
import 'package:book_hub/Components/BookTile.dart';
import 'package:book_hub/Models/Data.dart';
import 'package:book_hub/Pages/BookDetails/BookDetails.dart';
import 'package:book_hub/Pages/HomePage/Widgets/AppBar.dart';
import 'package:book_hub/Pages/HomePage/Widgets/CategoryWidgets.dart';
import 'package:book_hub/Pages/HomePage/Widgets/MyInputTextField.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Controller/BookController.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.put(BookController());
    bookController.getUserBook();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(14),
              color: Theme.of(context).colorScheme.primary,
              height: 460,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        HomeAppBar(),
                        SizedBox(
                          height: 70,
                        ),
                        Row(
                          children: [
                            Text(
                              "Good Morning.. ",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .background,
                                  ),
                            ),
                            Text(
                              "Harsh",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .background,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                "Time to read book and enhance your knowledge",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .background,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        MyInputTextField(),
                        SizedBox(
                          height: 25,
                        ),
                        Row(
                          children: [
                            Text(
                              "Topics",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .background,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 25,
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: categoryData
                                .map((e) =>
                                    CategoryWidgets(btnName: e["lebel"]!))
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Treanding",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Obx(
                      () => Row(
                        children: bookController.bookData.map((e) {
                          return BookCard(
                            title: e.title!,
                            coverUrl: e.coverUrl!,
                            ontap: () {
                              Get.to(() => BookDetails(book: e));
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        "Your Interests",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Obx(() {
                    if (bookController.bookData.isEmpty) {
                      return Center(child: CircularProgressIndicator());
                    }
                    return Column(
                      children: bookController.bookData.map((e) {
                        return Booktile(
                          title: e.title!,
                          coverUrl: e.coverUrl!,
                          author: e.author!,
                          price: e.price!,
                          rating: e.rating!,
                          totalRating: 12,
                          ontap: () {
                            Get.to(BookDetails(book: e));
                          },
                        );
                      }).toList(),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
