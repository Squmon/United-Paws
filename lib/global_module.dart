import 'package:flutter/material.dart';

class ActionTextButton extends StatelessWidget {
  final String text;
  final void Function() onTouch;
  const ActionTextButton(this.text, this.onTouch, {super.key});

  @override
  Widget build(BuildContext context) =>
      ElevatedButton(onPressed: onTouch, child: Text(text), style: ElevatedButton.styleFrom(primary: Colors.amber[700]),);
}

class NavigationButton extends StatelessWidget {
  final String windowName;
  late final Icon iCON;
  NavigationButton(this.windowName, IconData iconD, {super.key}) {
    iCON = Icon(iconD);
  }

  @override
  Widget build(BuildContext context) => IconButton(onPressed: (){
               Navigator.pushNamed(context, windowName);
             }, icon: iCON);
}

// class NavigationButton extends StatelessWidget {
//   final String windowName;
//   late final Icon iCON;
//   NavigationButton(this.windowName, IconData iconD, {super.key}) {
//     iCON = Icon(iconD);
//   }

//   @override
//   Widget build(BuildContext context) => Center(
//           child: SizedBox(
//         width: 50,
//         height: 50,
//         child: GestureDetector(
//             onTap: () {
//               Navigator.pushNamed(context, windowName);
//             },
//             child: iCON),
//       ));
// }
