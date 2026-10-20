import 'package:book_hub/Config/Colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Components/BackButton.dart';
import '../../Components/MultiLineTextField.dart';
import '../../Components/MyTextFormField.dart';
import '../../Controller/BookController.dart';

class AddNewBook extends StatelessWidget {
  const AddNewBook({super.key});

  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.put(BookController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              color: Theme.of(context).primaryColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  SizedBox(height: 5),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      MyBackButton(),
                                      Text(
                                        "ADD NEW BOOK",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(color: Colors.white),
                                      ),
                                      SizedBox(width: 70),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 60),
                        InkWell(
                            onTap: () {
                              bookController.pickImage();
                            },
                            child: Obx(
                              () => Container(
                                height: 190,
                                width: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color:
                                      Theme.of(context).colorScheme.background,
                                ),
                                child: Center(
                                  child: bookController.isImageUploading.value
                                      ? CircularProgressIndicator(
                                          color: primaryColor,
                                        )
                                      : bookController.imageUrl.value == ""
                                          ? Icon(Icons.add)
                                          : ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: Image.network(
                                                bookController.imageUrl.value,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                ),
                              ),
                            )),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: bookController.pdfUrl.value == ""
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.background,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: bookController.isPdfUploading.value
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: backgroudColor,
                                    ),
                                  )
                                : bookController.pdfUrl.value == ""
                                    ? InkWell(
                                        onTap: () {
                                          bookController.pickPDF();
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.upload_sharp,
                                              size: 30,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              "Book PDF",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .background,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : InkWell(
                                        onTap: () {
                                          bookController.pdfUrl.value = "";
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              width: 1,
                                              color: Colors.red,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.delete_sharp,
                                                size: 30,
                                                color: Colors.red,
                                              ),
                                              SizedBox(width: 5),
                                              Text(
                                                "Delete Pdf",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      color: Colors.red,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  MyTextFormField(
                    hintText: "Book Title",
                    icon: Icons.book,
                    controller: bookController.title,
                  ),
                  SizedBox(height: 20),
                  MultiLineTextField(
                    hintText: "Book Description",
                    controller: bookController.des,
                  ),
                  SizedBox(height: 20),
                  MyTextFormField(
                    hintText: "Author Name",
                    icon: Icons.person,
                    controller: bookController.auth,
                  ),
                  SizedBox(height: 20),
                  MyTextFormField(
                    hintText: "About Author",
                    icon: Icons.person,
                    controller: bookController.aboutAuth,
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: MyTextFormField(
                          isNumber: true,
                          hintText: "Price",
                          icon: Icons.currency_rupee,
                          controller: bookController.price,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: MyTextFormField(
                          hintText: "Pages",
                          isNumber: true,
                          icon: Icons.book,
                          controller: bookController.pages,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  MyTextFormField(
                    hintText: "Languages",
                    icon: Icons.book,
                    controller: bookController.language,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: Colors.red,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.close,
                                color: Colors.red,
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Cancel",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                          child: Obx(
                                () => Container(
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: bookController.isPdfUploading.value
                                  ? Center(
                                child: CircularProgressIndicator(),
                              )
                                  : InkWell(
                                onTap: () {
                                  bookController.createBook();
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.upload_sharp,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .background,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "POST",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .background,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
