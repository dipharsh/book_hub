import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showDialogImageSelection(
    {required BuildContext context,
      required Function() camera,
      required Function() gallery}) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          content: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(50)),
            ),
            width: double.maxFinite,
            child: ListView(shrinkWrap: true, children: <Widget>[
              ListTile(
                leading: Icon(
                  Icons.camera,
                  color: Colors.blue,
                ),
                title: Text(
                  "camera",
                  style: TextStyle(),
                ),
                onTap: () {
                  Navigator.pop(context);
                  camera!();
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.image,
                  color: Colors.blue,
                ),
                title: Text(
                  "images",
                ),
                onTap: () {
                  Navigator.pop(context);
                  gallery!();
                },
              ),
            ]),
          ),
        );
      });
}

void imageSelectionActionSheet(
    {required BuildContext context,
      required Function() camera,
      required Function() gallery}) {
  final action = CupertinoActionSheet(
    title: const Text("Select Files"),
    actions: <Widget>[
      CupertinoActionSheetAction(
        child: Text(
          "camera",
          style: TextStyle(
            color: Colors.blue,
          ),
        ),
        onPressed: () {
          Navigator.pop(context);
          camera();
        },
      ),
      CupertinoActionSheetAction(
        child: Text(
          "Image",
          style: TextStyle(
            color: Colors.blue,
          ),
        ),
        onPressed: () {
          Navigator.pop(context);
          gallery();
        },
      ),
    ],
    cancelButton: CupertinoActionSheetAction(
      isDestructiveAction: true,
      isDefaultAction: true,
      child: Text(
        "cancel",
        style: TextStyle(color: Colors.red),
      ),
      onPressed: () {
        Navigator.pop(context);
      },
    ),
  );
  showCupertinoModalPopup(context: context, builder: (context) => action);
}