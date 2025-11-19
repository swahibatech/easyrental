import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/// A custom text box widget.
///
/// This widget is a [Container] that displays a section name and a text value.
/// It also includes an edit button that can be used to modify the text value.
class MyTextBox extends StatelessWidget {
  /// The text to be displayed in the text box.
  final String text;

  /// The name of the section.
  final String sectionName;

  /// The function to be called when the edit button is pressed.
  final void Function()? onPressed;

  /// Creates a [MyTextBox] widget.
  ///
  /// The [text], [sectionName], and [onPressed] parameters are required.
  MyTextBox(
      {super.key,
      required this.text,
      required this.sectionName,
      required this.onPressed});

  @override
  /// Builds the widget tree for the [MyTextBox].
  ///
  /// This method returns a [Container] that contains a [Column] of widgets.
  /// The column contains a [Row] with the section name and an edit button,
  /// and a [Text] widget that displays the text value.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the text box.
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8)

      ),
      padding: const EdgeInsets.only(
        left: 15,
        bottom: 15,
      ),
      margin: const  EdgeInsets.only(left: 20, right: 20, top: 20),
      child:  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            //section name
            Text(sectionName,
            style: TextStyle(color: Colors.grey[500]),
            ),

            //edit button
            IconButton(onPressed: onPressed, 
            icon: Icon(Icons.settings),
            color: Colors.grey[400]
            ,
            ),


            
            ]
            
            ),

          //text
          Text(text),
        ],
      ),

    );
  }
}