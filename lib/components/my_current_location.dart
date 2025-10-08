import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/restaurant.dart';
import 'package:provider/provider.dart';

 class MyCurrentLocation extends StatelessWidget {
  const MyCurrentLocation({super.key});
  
  void openLocationSearchBox(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Your location"),
      content: const TextField(
        decoration:  InputDecoration(
          hintText: "Enter address...",
        ),
      ), 
      actions: [
        // Cancel button
        MaterialButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),

        // Save button
        MaterialButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    ), // AlertDialog
  );
  
}


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Consumer<Restaurant>(builder: (context, restaurant, child) =>Text(
            restaurant.deliveryAddress, 
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
              fontWeight: FontWeight.bold,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => openLocationSearchBox(context),
            child: Row(children: [
              //address
              Text('some address',style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
                fontWeight: FontWeight.bold,
                ),
              ),
              
              //drop down menu
              Icon(Icons.keyboard_arrow_down_rounded),
            ],),
          )
          
        ],
      ),
    );
  }
}