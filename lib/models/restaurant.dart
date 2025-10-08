import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:food_delivery_app/models/cart_item.dart';
import 'package:intl/intl.dart';

import 'food.dart';

class Restaurant extends ChangeNotifier {
  //list of food menu
  final List<Food> _menu = [
    //burgers
    Food(
      name: "Aloha burger",
      description: "A juicy beef patty with grilled pineapple, crispy bacon, melted cheese, and tangy BBQ sauce on a toasted bun.",
      imagePath: "lib/images/burgers/aloha_burger.jpg",
      price: 68.99,
      category: FoodCategory.burgers,
      availableaddons: [
        Addon(name: "Extra cheese", price: 1.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocados", price: 1.99),
      ],
    ),
    Food(
      name: "BBQ Burger",
      description: "A smoky beef patty layered with melted cheese, crispy onions, lettuce, and rich BBQ sauce on a toasted bun.",
      imagePath: "lib/images/burgers/bbq_burger.jpg",
      price: 74.99,
      category: FoodCategory.burgers,
      availableaddons: [
        Addon(name: "Crispy Onion Rings ", price: 1.99),
        Addon(name: "Grilled Bacon Strips", price: 1.99),
        Addon(name: "Cheddar Cheese Melt", price: 1.99),
      ],
    ),
    Food(
      name: "Bluemoon Burger",
      description: "A juicy beef patty topped with creamy blue cheese, caramelized onions, lettuce, and a hint of garlic mayo on a toasted bun.",
      imagePath: "lib/images/burgers/bluemoon_burger.jpg",
      price: 74.99,
      category: FoodCategory.burgers,
      availableaddons: [
        Addon(name: "Caramelized Onions", price: 1.99),
        Addon(name: "Rocket (Arugula)", price: 1.99),
        Addon(name: "Garlic Aioli", price: 1.99),
      ],
    ),
    Food(
      name: "Classic Cheeseburger",
      description: "A juicy beef patty with molten cheese, lettuce, tomato and a hint of onion & pickle.",
      imagePath: "lib/images/burgers/cheese_burger.jpg",
      price: 54.99,
      category: FoodCategory.burgers,
      availableaddons: [
        Addon(name: "Pickles ", price: 1.99),
        Addon(name: "Griled Onions", price: 1.99),
        Addon(name: "Tomato Slices", price: 1.99),
      ],
    ),
    Food(
      name: "Veggie Burger",
      description: "A hearty plant-based patty with fresh lettuce, tomato, onion, and creamy mayo on a toasted bun.",
      imagePath: "lib/images/burgers/veggie_burger.jpg",
      price: 39.99,
      category: FoodCategory.burgers,
      availableaddons: [
        Addon(name: "Avocado Slices", price: 1.99),
        Addon(name: "Hummus Spread", price: 1.99),
        Addon(name: "Roasted Red Peppers", price: 1.99),
      ],
    ),
    //desserts
    Food(
      name: "Cheesecake",
      description: "A rich and creamy dessert with a smooth cheese filling on a buttery biscuit base, often topped with fruit or syrup.",
      imagePath: "lib/images/desserts/cheesecake.jpg",
      price: 36.99,
      category: FoodCategory.desserts,
      availableaddons: [
        Addon(name: "Extra cheese", price: 1.99),
        Addon(name: "Bacon", price: 1.99),
        Addon(name: "Avocados", price: 1.99),
      ],
    ),
    Food(
      name: "Chocolate Cake",
      description: "A rich and creamy dessert with a smooth cheese filling on a buttery biscuit base, often topped with fruit or syrup.",
      imagePath: "lib/images/desserts/chocolate_cake.jpg",
      price: 32.99,
      category: FoodCategory.desserts,
      availableaddons: [
        Addon(name: "Strawberry compote", price: 1.99),
        Addon(name: "Whipped Cream", price: 1.99),
        Addon(name: "Crushed graham cracker topping", price: 1.99),
      ],
    ),
    Food(
      name: "Fruit Salad",
      description: "A refreshing mix of seasonal fruits like melon, grapes, pineapple, and berries, served chilled and sometimes drizzled with honey or citrus juice.",
      imagePath: "lib/images/desserts/fruit_salad.jpg",
      price: 17.99,
      category: FoodCategory.desserts,
      availableaddons: [
        Addon(name: "Mint Leaves", price: 1.99),
        Addon(name: "Honey drizzle", price: 1.99),
        Addon(name: "Yogurt dollop", price: 1.99),
      ],
    ),
    Food(
      name: "Ice Cream Sundae",
      description: "Scoops of creamy ice cream topped with chocolate syrup, whipped cream, nuts, and a cherry on top.",
      imagePath: "lib/images/desserts/ice_cream_sundae.jpg",
      price: 27.99,
      category: FoodCategory.desserts,
      availableaddons: [
        Addon(name: "Chocolate syrup", price: 1.99),
        Addon(name: "Crushed peanuts", price: 1.99),
        Addon(name: "Maraschino cherry", price: 1.99),
      ],
    ),
    Food(
      name: "Malva Pudding",
      description: "A warm, spongy South African dessert made with apricot jam, soaked in a creamy sauce and served with custard or ice cream.",
      imagePath: "lib/images/desserts/malva_pudding.png",
      price: 32.99,
      category: FoodCategory.desserts,
      availableaddons: [
        Addon(name: "Custard sauce", price: 1.99),
        Addon(name: "Vanilla ice cream", price: 1.99),
        Addon(name: "Toasted coconut flakes", price: 1.99),
      ],
    ),
    //drinks
    Food(
      name: "Fruit Juice",
      description: "A chilled, refreshing drink made from freshly squeezed or blended fruits like orange, mango, or apple.",
      imagePath: "lib/images/drinks/fruit_juice.jpg",
      price: 14.99,
      category: FoodCategory.drinks,
      availableaddons: [
        Addon(name: "Mint sprig", price: 1.99),
        Addon(name: "Lemon wedge", price: 1.99),
        Addon(name: "Ice cubes", price: 1.99),
      ],
    ),
    Food(
      name: "Iced Tea",
      description: "A chilled and refreshing tea served over ice, often flavored with lemon, peach, or mint.",
      imagePath: "lib/images/drinks/iced_tea.jpg",
      price: 14.99,
      category: FoodCategory.drinks,
      availableaddons: [
        Addon(name: "Lemon slice", price: 1.99),
        Addon(name: "Fresh mint", price: 1.99),
        Addon(name: "Honey", price: 1.99),
      ],
    ),
    Food(
      name: "Lemonade",
      description: "A sweet and tangy drink made from fresh lemon juice, sugar, and cold water, served chilled over ice.",
      imagePath: "lib/images/drinks/lemonade.jpg",
      price: 12.99,
      category: FoodCategory.drinks,
      availableaddons: [
        Addon(name: "Basil leaves", price: 1.99),
        Addon(name: "Cucumber slices", price: 1.99),
        Addon(name: "Sparkling Water", price: 1.99),
      ],
    ),
    Food(
      name: "Mocktail",
      description: "A vibrant non-alcoholic drink made with fruit juices, herbs, and soda, served chilled and garnished for a refreshing twist.",
      imagePath: "lib/images/drinks/mocktail.jpg",
      price: 18.99,
      category: FoodCategory.drinks,
      availableaddons: [
        Addon(name: "Fruit skewers", price: 1.99),
        Addon(name: "Sugar rim", price: 1.99),
        Addon(name: "Splash of soda", price: 1.99),
      ],
    ),
    Food(
      name: "Soda",
      description: "A fizzy, sweet carbonated drink available in flavors like cola, lemon-lime, or orange, served chilled over ice.",
      imagePath: "lib/images/drinks/soda.jpg",
      price: 16.99,
      category: FoodCategory.drinks,
      availableaddons: [
        Addon(name: "Lime wedge", price: 1.99),
        Addon(name: "Ice cubes", price: 1.99),
        Addon(name: "Flavored syrup", price: 1.99),
      ],
    ),
    //salads
    Food(
      name: "Asian Sesame Salad",
      description: " A crisp mix of shredded cabbage, carrots, and greens tossed with sesame seeds, crunchy noodles, and a tangy sesame-ginger dressing.",
      imagePath: "lib/images/salads/asian_sesame.jpg",
      price: 25.99,
      category: FoodCategory.salads,
      availableaddons: [
        Addon(name: "Crispy wonton strips", price: 1.99),
        Addon(name: "Edamame", price: 1.99),
        Addon(name: "Sesame seeds", price: 1.99),
      ],
    ),
    Food(
      name: "Caesar Salad",
      description: "Crisp romaine lettuce tossed with creamy Caesar dressing, crunchy croutons, and shaved Parmesan cheese.",
      imagePath: "lib/images/salads/caesar_salad.jpg",
      price: 27.99,
      category: FoodCategory.salads,
      availableaddons: [
        Addon(name: "Grilled chicken", price: 1.99),
        Addon(name: "Anchovies", price: 1.99),
        Addon(name: "Shaved Parmesan", price: 1.99),
      ],
    ),
    Food(
      name: "Caprese Salad",
      description: "Fresh mozzarella slices layered with ripe tomatoes and basil leaves, drizzled with olive oil and balsamic glaze.",
      imagePath: "lib/images/salads/caprese_salad.jpg",
      price: 28.99,
      category: FoodCategory.salads,
      availableaddons: [
        Addon(name: "Balsamic glaze", price: 1.99),
        Addon(name: "Cracked black pepper", price: 1.99),
        Addon(name: "Toasted pine nuts", price: 1.99),
      ],
    ),
    Food(
      name: "Cobb Salad",
      description: "A hearty mix of lettuce, grilled chicken, crispy bacon, avocado, boiled egg, tomato, and blue cheese, served with a tangy vinaigrette.",
      imagePath: "lib/images/salads/cobb_salad.jpg",
      price: 32.99,
      category: FoodCategory.salads,
      availableaddons: [
        Addon(name: "Blue cheese crumbles", price: 1.99),
        Addon(name: "Hard-boiled egg", price: 1.99),
        Addon(name: "Avocado", price: 1.99),
      ],
    ),
    Food(
      name: "Greek Salad",
      description: "A fresh mix of tomatoes, cucumbers, red onion, Kalamata olives, and feta cheese, tossed with olive oil and oregano.",
      imagePath: "lib/images/salads/greek_salad.jpg",
      price: 28.99,
      category: FoodCategory.salads,
      availableaddons: [
        Addon(name: "Kalamata olives", price: 1.99),
        Addon(name: "Feta cheese", price: 1.99),
        Addon(name: "Red onion slices", price: 1.99),
      ],
    ),
    //sides
    Food(
      name: "Alfredo",
      description: "A creamy pasta dish made with fettuccine noodles tossed in a rich Parmesan and butter sauce, often served with grilled chicken or mushrooms.",
      imagePath: "lib/images/sides/alfredo.jpg",
      price: 11.99,
      category: FoodCategory.sides,
      availableaddons: [
        Addon(name: "Grilled chicken", price: 1.99),
        Addon(name: "Steamed broccoli", price: 1.99),
        Addon(name: "Garlic bread", price: 1.99),
      ],
    ),
    Food(
      name: "Corn on a Cobb",
      description: "A whole ear of sweet corn, boiled or grilled, served with butter and a sprinkle of salt or seasoning.",
      imagePath: "lib/images/sides/corn_on_a_cobb.jpg",
      price: 13.99,
      category: FoodCategory.sides,
      availableaddons: [
        Addon(name: "Herb butter", price: 1.99),
        Addon(name: "Parmesan cheese", price: 1.99),
        Addon(name: "Chili flakes", price: 1.99),
      ],
    ),
    Food(
      name: "French Fries",
      description: "Crispy golden potato sticks, lightly salted and served hot, perfect as a side or snack.",
      imagePath: "lib/images/sides/french_fries.jpg",
      price: 17.99,
      category: FoodCategory.sides,
      availableaddons: [
        Addon(name: "Cheese sauce", price: 1.99),
        Addon(name: "Bacon bits", price: 1.99),
        Addon(name: "Cajun seasoning", price: 1.99),
      ],
    ),
    Food(
      name: "Garlic Bread",
      description: "Warm slices of crusty baguette brushed with a savory garlic butter, toasted until golden and fragrant, often sprinkled with herbs or melted cheese.",
      imagePath: "lib/images/sides/garlic_bread.jpg",
      price: 9.99,
      category: FoodCategory.sides,
      availableaddons: [
        Addon(name: "Mozzarella topping", price: 1.99),
        Addon(name: "Parsley sprinkle", price: 1.99),
        Addon(name: "Marinara dip", price: 1.99),
      ],
    ),
    Food(
      name: "Mozarella Sticks",
      description: "Crunchy golden breaded sticks filled with gooey, melted mozzarella cheese, served hot and perfect for dipping in marinara or spicy sauces.",
      imagePath: "lib/images/sides/mozarella_sticks.jpg",
      price: 9.99,
      category: FoodCategory.sides,
      availableaddons: [
        Addon(name: "Marinara sauce", price: 1.99),
        Addon(name: "Ranch dip", price: 1.99),
        Addon(name: "Jalapeño slices", price: 1.99),
      ],
    ),
  ];
  
   //user cart
  final List<CartItem> _cart = [];
  
  //delivery address. changable  by user
  String _deliveryAddress = 'Long Ring Long Land Island';
  
  /*
  
  G E T T E R S
  
   */
  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress; 
  
  /*
  
  
  O P E R A T I O N S
  
   */
 

  //add to cart
  void addToCart(Food food, List<Addon> selectedAddons) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      /// check if the food items are the same
      bool isSameFood = item.food == food;

      // check if the list of selected addons are the same
      bool isSameAddons =
          ListEquality().equals(item.selectedAddons, selectedAddons);

      // return true only if both food and addons match
      return isSameFood && isSameAddons;

    });
    
    // if item already exists, increase its quantity
if (cartItem != null) {
  cartItem.quantity++;
}

    // otherwise, add a new cart item to the cart
    else {
      _cart.add(
        CartItem(
          food: food,
          selectedAddons: selectedAddons,
        ),
      );
    }

    // notify listeners about the change
    notifyListeners(); 
   }

  
  // remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex != -1) {
      // if quantity is more than 1, decrease it
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } 
      // otherwise, remove the item from the cart
      else {
        _cart.removeAt(cartIndex);
      }   
    }
    notifyListeners();
  }

  
  // get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    // loop through each item in the cart
    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.food.price;

      // add the price of each selected addon
      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }

      // multiply by quantity and add to total
      total += itemTotal * cartItem.quantity;
    }

    return total;
  }

  
  // get total number of items in cart
  int getTotalItemCount() {
    int totalItemCount = 0;

    // loop through each cart item and add its quantity
    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }

    return totalItemCount;
  }

  
  //clear cart
  void clearCart(){
    _cart.clear();
    notifyListeners();
  }
  
  //update delivery address
  void updateDeliveryAddress(String newAddress){
    _deliveryAddress = newAddress;
    notifyListeners();
  }
  
  /*
  
  H E L P E R S
  
   */
  
  //generate a reciept
  String displayCartReceipt() {
  final receipt = StringBuffer();
  receipt.writeln("Here's your receipt.");
  receipt.writeln();

  // format the date to include up to seconds only
  String formattedDate =
      DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

  receipt.writeln(formattedDate);
  receipt.writeln();
  receipt.writeln("------------");

  for (final cartItem in _cart) {
    receipt.writeln(
        "${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}");
    if (cartItem.selectedAddons.isNotEmpty) {
      receipt.writeln("  Add-ons: ${_formatAddons(cartItem.selectedAddons)}");
    }
    receipt.writeln();
  }

  receipt.writeln("------------");
  receipt.writeln("Total Items: ${getTotalItemCount()}");
  receipt.writeln("Total Price: ${_formatPrice(getTotalPrice())}");

  return receipt.toString();
}

  
  
  
  // format double value into money
  String _formatPrice(double price) {
    return "\$${price.toStringAsFixed(2)}";
  }

  // format list of addons into a string summary
  String _formatAddons(List<Addon> addons) {
    return addons
      .map((addon) => "${addon.name} (${_formatPrice(addon.price)})")
      .join(", ");
  }

  
  
}