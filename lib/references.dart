import 'package:firebase_database/firebase_database.dart';

final DatabaseReference databaseReferencefixed =
    FirebaseDatabase.instance.ref().child('fixed');

final DatabaseReference databaseReferenceUser =
    FirebaseDatabase.instance.ref().child('users/03006884579');

final DatabaseReference databaseReferenceItems =
    FirebaseDatabase.instance.ref().child('items');

final DatabaseReference databaseReferenceFavourites =
    FirebaseDatabase.instance.ref().child('users/03006884579/favourites');

final DatabaseReference databaseReferenceCart =
    FirebaseDatabase.instance.ref().child('users/03006884579/cart');

final DatabaseReference databaseReferenceCoupons =
    FirebaseDatabase.instance.ref().child('users/03006884579/coupons');

final DatabaseReference databaseReferenceOrders =
    FirebaseDatabase.instance.ref().child('orders');

final DatabaseReference databaseReferenceOrdersHistory =
    FirebaseDatabase.instance.ref().child('users/03006884579/orders');

final DatabaseReference databaseReferenceUserInfo =
    FirebaseDatabase.instance.ref().child('users/03006884579/info');
