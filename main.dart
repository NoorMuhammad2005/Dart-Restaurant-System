import 'dart:io';


class MenuItem {
  final int id;
  final String name;
  final double price;
  MenuItem(this.id, this.name, this.price);
}

class OrderItem {
  final MenuItem item;
  int quantity;
  OrderItem(this.item, this.quantity);

  double get total => item.price * quantity;
}

class Order {
  List<OrderItem> items = [];
  double get subtotal => items.fold(0.0, (sum, oi) => sum + oi.total);
}



// MENU 


List<MenuItem> menu = [
  MenuItem(1, "Burger", 350),
  MenuItem(2, "Pizza", 1200),
  MenuItem(3, "Fries", 150),
  MenuItem(4, "Drink", 80),
];

MenuItem? findMenuItem(int id) {
  for (var m in menu) {
    if (m.id == id) return m;
  }
  return null;
}


bool hasSeenMenu = false;




void welcomeScreen() {
  print("==============================================");
  print("           WELCOME TO RESTAURANT SYSTEM       ");
  print("==============================================\n");

  stdout.write("Shuru karein? (y/n): ");
  String? input = stdin.readLineSync();

  if (input == null || input.toLowerCase() != "y") {
    print("Program band ho gaya. Shukriya!");
    exit(0);
  }

  print("\nSystem start ho raha hai...\n");
}

void showMenu() {
  print("\n----- MENU -----");
  for (var item in menu) {
    print("${item.id}. ${item.name} - Rs. ${item.price}");
  }
  print("----------------");

  hasSeenMenu = true;
}

void viewCurrentOrder(Order order) {
  if (order.items.isEmpty) {
    print("No items in order yet.");
    return;
  }

  print("\n----- CURRENT ORDER -----");
  for (var oi in order.items) {
    print("${oi.item.name} x ${oi.quantity} = Rs. ${oi.total}");
  }
  print("Subtotal: Rs. ${order.subtotal}");
}

void printBill(Order order) {
  print("\n======= BILL RECEIPT =======");
  for (var oi in order.items) {
    print("${oi.item.name} x ${oi.quantity} = Rs. ${oi.total}");
  }
  print("----------------------------");
  print("TOTAL: Rs. ${order.subtotal}");
  print("============================");
  print("Order complete. Thank you! 🍽️\n");
}




void placeOrder() {
  Order order = Order();
  bool adding = true;

  print("\n=== PLACE ORDER ===");
  showMenu(); 

  while (adding) {
    stdout.write("Enter Item ID to add: ");
    int? id = int.tryParse(stdin.readLineSync() ?? "");
    if (id == null) {
      print("Invalid input, try again.");
      continue;
    }

    MenuItem? item = findMenuItem(id);
    if (item == null) {
      print("Item not found!");
      continue;
    }

    stdout.write("Enter quantity: ");
    int? qty = int.tryParse(stdin.readLineSync() ?? "");
    if (qty == null || qty <= 0) {
      print("Invalid quantity!");
      continue;
    }

    order.items.add(OrderItem(item, qty));
    print("Added to order: ${item.name} x $qty");

    stdout.write("Add more items? (y/n): ");
    String? more = stdin.readLineSync();
    if (more == null || more.toLowerCase() != "y") {
      adding = false;
    }
  }

  if (order.items.isNotEmpty) {
    viewCurrentOrder(order);

    stdout.write("Print bill now? (y/n): ");
    String? printChoice = stdin.readLineSync();
    if (printChoice != null && printChoice.toLowerCase() == 'y') {
      printBill(order);
    } else {
      print("Order saved but bill not printed.");
    }
  } else {
    print("Order empty. Nothing to print.");
  }
}




void main() {
  welcomeScreen();

  while (true) {
    print("\n=== CUSTOMER MENU ===");

    print("1) Show Menu");

    if (hasSeenMenu) {
      print("2) Place Order");
      print("3) Exit");
    } else {
      print("2) Exit");
    }

    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync();

    // BEFORE MENU SEEN
    if (!hasSeenMenu) {
      if (choice == "1") {
        showMenu();
      } else if (choice == "2") {
        print("Thank you! Program exiting.");
        exit(0);
      } else {
        print("Invalid choice!");
      }
      continue;
    }

 
    switch (choice) {
      case "1":
        showMenu();
        break;

      case "2":
        placeOrder();
        break;

      case "3":
        print("Thank you! Program exiting.");
        exit(0);

      default:
        print("Invalid choice!");
    }
  }
}
