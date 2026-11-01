import 'dart:convert';

// E-Commerce Warenkorb mit komplexer JSON-Struktur
void main() {
  print("######### getShoppingCartApp #########");
  print('');
  Product milk = Product(
    id: 1,
    name: 'Milch',
    price: 1.25,
    category: 'Lebensmittel',
    inStock: true,
  );
  Product dress = Product(
    id: 2,
    name: 'Kleid',
    price: 35.98,
    category: 'Kleidung',
    inStock: true,
  );
  Product ball = Product(
    id: 3,
    name: 'Ball',
    price: 5.85,
    category: 'Spielzeug',
    inStock: true,
  );

  CartItem food = CartItem(product: milk, quantity: 2);
  CartItem cloth = CartItem(product: dress, quantity: 3);
  CartItem toy = CartItem(product: ball, quantity: 1);

  ShoppingCart shoppingBasket = ShoppingCart(
    items: [food, cloth, toy],
    customerName: 'Anna Kluge',
  );

  String shoppingBasketString = jsonEncode(shoppingBasket.toJson());
  print("--------------- ShoppingCart String ---------------");
  print("$shoppingBasketString");
  print("");
  print("--------------- ShoppingCart Map ---------------");
  Map<String, dynamic> shoppingBasketMap = jsonDecode(shoppingBasketString);
  shoppingBasketMap.forEach((item, index) {
    print('$item: $index');
  });
  print("");
  print("--------------- ShoppingCart Object ---------------");
  ShoppingCart shoppingBasketObject = ShoppingCart.fromJson(shoppingBasketMap);
  print(shoppingBasketObject.toString());
}

class Product {
  int id;
  String name;
  double price;
  String category;
  bool inStock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.inStock,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'inStock': inStock,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      inStock: json['inStock'] as bool,
    );
  }
}

class CartItem {
  Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'product': product.toJson(), 'quantity': quantity};
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }
}

class ShoppingCart {
  List<CartItem> items;
  String customerName;
  double totalValue = 0.0;

  ShoppingCart({required this.items, required this.customerName});

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'customerName': customerName,
    };
  }

  factory ShoppingCart.fromJson(Map<String, dynamic> json) {
    var cart = ShoppingCart(
      items: (json['items'] as List)
          .map((cart) => CartItem.fromJson(cart as Map<String, dynamic>))
          .toList(),
      customerName: json['customerName'] as String,
    );

    cart.totalValue = cart.items
        .map((item) => item.quantity * item.product.price)
        .fold(cart.totalValue, (value, element) => value + element);
    return cart;
  }

  @override
  String toString() {
    String itemsDescriptions = items
        .map(
          (item) =>
              '\nProdukt: "${item.product.name}" Preis: "${item.product.price}€" Kategorie: "${item.product.category}"',
        )
        .join(' ');
    return '$customerName hat folgende Produkte bestellt: ${itemsDescriptions} \nGesamtsumme: ${totalValue.toStringAsFixed(2)}€';
  }
}
