import 'package:book_hub/Pages/ProfilePage/ProfilePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Config/Colors.dart';
import '../../../Controller/AuthController.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              SizedBox(
                height: 33,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.home,
                    color: Colors.white,
                    size: 35,
                  ),
                  Text(
                    "Book Hub",
                    style: Theme
                        .of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      Get.to(ProfilePage());
                    },
                    child: CircleAvatar(
                      backgroundColor: Theme
                          .of(context)
                          .colorScheme
                          .background,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.network(
                              authController.auth.currentUser!.photoURL!,
                            )
                        )
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}