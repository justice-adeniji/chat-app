import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String place_holder;
  final bool obsure_text;
  final TextEditingController controller;

  const MyTextField({
    super.key,
    required this.place_holder,
    required this.obsure_text,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 25),
      child: TextField(
        controller: controller,
        obscureText: obsure_text,
          decoration: InputDecoration(

            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.primary,
              ),
            ),
            fillColor: Theme.of(context).colorScheme.secondary,
            filled: true,
            hintText: place_holder,
            hintStyle: TextStyle(color: Theme.of(context).colorScheme.primary,),


          ),

      ),
    );
  }
}
