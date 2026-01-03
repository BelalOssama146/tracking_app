import 'package:flutter/material.dart';

bool isDialogShown = false;
Future<void> showLoading(BuildContext context){
  isDialogShown = true;
  return showDialog(
      context: context,
          barrierDismissible: false,
          builder: (_) {
            return AlertDialog(
              content: Row(
                children: [
                  Text("Loading",),
                  Spacer(),
                  CircularProgressIndicator()
                ],
              ),);
          }
  );
}
void hideDialog(BuildContext context){
  if(isDialogShown == false){
    return;
  }
  isDialogShown = false;
  Navigator.pop(context);
}
Future<void> showMessage(BuildContext context,
{
  String? title,
  String? body,
  String? posButtonTitle,
  String? negButtonTitle,
  Function? posButtonClick,
  Function? negButtonClick,
  bool isDismissible = true
}){
  isDialogShown = true;
  return showDialog(
      context: context,
      builder: (dialogContext){
        return AlertDialog(
          title: title != null? Text(title): null,
          content: body != null? Text(body): null,
          actions: [
            if(posButtonTitle!= null)
              TextButton(onPressed: (){
                Navigator.pop(dialogContext);
                posButtonClick?.call();
              },
                child: Text(posButtonTitle),),
            if(negButtonTitle != null)
              TextButton(onPressed: (){
                Navigator.pop(dialogContext);
                negButtonClick?.call();
              }, child: Text(negButtonTitle)),
          ],
        );
      }
  );
}