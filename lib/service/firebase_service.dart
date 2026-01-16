
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/product.dart';

class FirebaseService {
  final CollectionReference collection =
      FirebaseFirestore.instance.collection('products');

  Stream<List<Product>> getProducts() {
    return collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Product.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<void> addProduct(Product product) {
    return collection.add(product.toMap());
  }

  Future<void> updateProduct(Product product) {
    return collection.doc(product.id).update(product.toMap());
  }

  Future<void> deleteProduct(String id) {
    return collection.doc(id).delete();
  }
}
