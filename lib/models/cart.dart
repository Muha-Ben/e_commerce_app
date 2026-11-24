import 'package:e_commerce_app/models/shoe.dart';
import 'package:flutter/widgets.dart';

class Cart extends ChangeNotifier {
  // List of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'AirJordan',
      price: '130',
      imagePath: 'images/AirJordan.png',
      discription: 'The best option for a great person like you',
    ),
    Shoe(
      name: 'AirMax',
      price: '140',
      imagePath: 'images/AirMax.png',
      discription: 'We gaurantee you would like it',
    ),
    Shoe(
      name: 'Simple Jordan',
      price: '170',
      imagePath: 'images/SimpleJordan.png',
      discription: 'Laxuarious Shoe for you',
    ),
    Shoe(
      name: 'UltraBoost',
      price: '340',
      imagePath: 'images/UltraBoost.png',
      discription: 'The best option for stylish people',
    ),
  ];
  // List of items in user cart
  List<Shoe> userCart = [];
  // get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item form cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
