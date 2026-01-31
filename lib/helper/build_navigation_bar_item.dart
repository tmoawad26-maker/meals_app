import 'package:flutter/material.dart';
List<BottomNavigationBarItem> buildListBottomNavigationBarItem(
    List<BottomNavigationBarItem> bottomNavItems,
    int countItems
    ) {
  List<BottomNavigationBarItem> bottomNavigationBarItems = [];
    for(var item in bottomNavItems)
      {
        bottomNavigationBarItems.add(item);
      }
    return bottomNavigationBarItems;
}