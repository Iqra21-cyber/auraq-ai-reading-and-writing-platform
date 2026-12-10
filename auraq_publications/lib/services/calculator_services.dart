import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/bulk_model.dart';

class CalculatorServices {
  //Get all tasks Bulk Calculator
  Stream<List<BulkModel>> getAllTasks(String userID) {
    return FirebaseFirestore.instance
        .collection('bulkCollection')
        .where('userID', isEqualTo: userID)
        // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((event) =>
            event.docs.map((e) => BulkModel.fromJson(e.data())).toList());
  }

  //Get all Books
  Stream<List<BulkModel>> getAllTasksforAnyone(String userID) {
    return FirebaseFirestore.instance
        .collection('bookCollection')
        .where('userID', isEqualTo: userID)
        // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((bookList) => bookList.docs
            .map((singleBook) => BulkModel.fromJson(singleBook.data()))
            .toList());
  }

  Stream<List<BulkModel>> getAllTasksforAnyoneFavorites() {
    return FirebaseFirestore.instance
        .collection('bookCollection')

    // .orderBy('createdAt', descending: true)
        .snapshots()
        .map((bookList) => bookList.docs
        .map((singleBook) => BulkModel.fromJson(singleBook.data()))
        .toList());
  }

  //Get all Forms
  Stream<List<BulkModel>> getAllAuthorsForms(String userID) {
    return FirebaseFirestore.instance
        .collection('authorCollection')
        .where('userID', isEqualTo: userID)
    // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((bookList) => bookList.docs
        .map((singleBook) => BulkModel.fromJson(singleBook.data()))
        .toList());
  }


  //Get all Invoices
  Stream<List<BulkModel>> getAllInvoices(String userID) {
    return FirebaseFirestore.instance
        .collection('invoiceCollection')
        .where('userID', isEqualTo: userID)
    // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((bookList) => bookList.docs
        .map((singleBook) => BulkModel.fromJson(singleBook.data()))
        .toList());
  }

  //Create new task
  Future createNewTask(BulkModel model) async {
    DocumentReference docRef =
        FirebaseFirestore.instance.collection('bulkCollection').doc();
    return await FirebaseFirestore.instance
        .collection('bulkCollection')
        .doc(docRef.id.toString())
        .set(model.toJson(docRef.id));
  }

  //Create New Book
  Future createNewTaskAnyOne(BulkModel model) async {
    DocumentReference docRef =
        FirebaseFirestore.instance.collection('bookCollection').doc();
    return await FirebaseFirestore.instance
        .collection('bookCollection')
        .doc(docRef.id.toString())
        .set(model.toJson(docRef.id));
  }
   //Create New Author Form
  Future createNewAuthorForm(BulkModel model) async {
    DocumentReference docRef =
    FirebaseFirestore.instance.collection('authorCollection').doc();
    return await FirebaseFirestore.instance
        .collection('authorCollection')
        .doc(docRef.id.toString())
        .set(model.toJson(docRef.id));
  }

  //Create New Invoice
  Future createNewInvoice(BulkModel model) async {
    DocumentReference docRef =
    FirebaseFirestore.instance.collection('invoiceCollection').doc();
    return await FirebaseFirestore.instance
        .collection('invoiceCollection')
        .doc(docRef.id.toString())
        .set(model.toJson(docRef.id));
  }

  //Update Task
  Future updateTask(BulkModel model) async {
    return await FirebaseFirestore.instance
        .collection('bulkCollection')
        .doc(model.docId)
        .update({
      'pages': model.pages,
      'binding': model.binding,
      'copies': model.copies,
      'profit': model.profit,
      'profittot': model.profittot,
      'grandtotalcost': model.grandtotalcost,
      'percopycost': model.percopycost,
      'bookName': model.bookName,
      'productImage': model.productImage,
      'authorName': model.authorName,
      'quantity': model.quantity,
    });
  }

  //Update Task for Book Collection
  Future updateTaskAnyOne(BulkModel model) async {
    return await FirebaseFirestore.instance
        .collection('bookCollection')
        .doc(model.docId)
        .update({
      'pages': model.pages,
      'binding': model.binding,
      'copies': model.copies,
      'profit': model.profit,
      'profittot': model.profittot,
      'grandtotalcost': model.grandtotalcost,
      'percopycost': model.percopycost,
      'bookName': model.bookName,
      'productImage': model.productImage,
      'authorName': model.authorName,
      'quantity': model.quantity,
      'paperType': model.paperType,
    });
  }

  //Update Author Form
  Future updateAuthorForm(BulkModel model) async {
    return await FirebaseFirestore.instance
        .collection('authorCollection')
        .doc(model.docId)
        .update({
      'authorName': model.authorName,
      'authorNumber': model.authorNumber,
      'authorEmail': model.authorEmail,
      'authorCity': model.authorCity,
      'bookName': model.bookName,
      'pages': model.pages,
      'language': model.language,
      'aboutBook': model.aboutBook,
      'aboutAuthor': model.aboutAuthor,
      'reviews': model.reviews,
      'productImage': model.productImage,
    });
  }


  //Update Invoice
  Future updateInvoice(BulkModel model) async {
    return await FirebaseFirestore.instance
        .collection('invoiceCollection')
        .doc(model.docId)
        .update({
      'firstItem': model.firstItem,
      'secondItem': model.secondItem,
      'thirdItem': model.thirdItem,
      'fourthItem': model.fourthItem,
      'fifthItem': model.fifthItem,
      'sixItem': model.sixItem,
      'sevenItem': model.sevenItem,
      'firstQuantity': model.firstQuantity,
      'secondQuantity': model.secondQuantity,
      'thirdQuantity': model.thirdQuantity,
      'fourthQuantity': model.fourthQuantity,
      'fifthQuantity': model.fifthQuantity,
      'sixQuantity': model.sixQuantity,
      'sevenQuantity': model.sevenQuantity,
      'pricefirst': model.pricefirst,
      'pricetwo': model.pricetwo,
      'pricethree': model.pricethree,
      'pricefour': model.pricefour,
      'pricefive': model.pricefive,
      'pricesix': model.pricesix,
      'priceseven': model.priceseven,
      'authorCity': model.authorCity,
      'authorName': model.authorName,
      'createdAtDate': model.createdAtDate,
      'aboutBook': model.aboutBook,
      'totalcost': model.totalcost,
      'createdAt': model.createdAt,
    });
  }



  //Delete Task
  Future deleteTask(String bulkId) async {
    return await FirebaseFirestore.instance
        .collection('bulkCollection')
        .doc(bulkId)
        .delete();
  }

  //Delete Invoice
  Future deleteInvoice(String bulkId) async {
    return await FirebaseFirestore.instance
        .collection('invoiceCollection')
        .doc(bulkId)
        .delete();
  }
 //Delete Author Form
  Future deleteAuthorForm(String bulkId) async {
    return await FirebaseFirestore.instance
        .collection('authorCollection')
        .doc(bulkId)
        .delete();
  }

  //Delete Task AnyOne
  Future deleteTaskAnyOne(String bulkId) async {
    return await FirebaseFirestore.instance
        .collection('bookCollection')
        .doc(bulkId)
        .delete();
  }

  //Mark Task as completed
  Future markTaskAsCompleted(String bulkId, double discount) async {
    return await FirebaseFirestore.instance
        .collection('bulkCollection')
        .doc(bulkId)
        .update({'onDiscount': true, 'discount': discount});
  }

  //Mark task as completed anyone
  Future markTaskAsCompletedAnyOne(String bulkId, double discount) async {
    return await FirebaseFirestore.instance
        .collection('bookCollection')
        .doc(bulkId)
        .update({'onDiscount': true, 'discount': discount});
  }

  //Get all completed tasks
  Stream<List<BulkModel>> getAllCompletedTasks(String userID) {
    return FirebaseFirestore.instance
        .collection('bulkCollection')
        .where('onDiscount', isEqualTo: true)
        .where('userID', isEqualTo: userID)
        // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((taskList) => taskList.docs
            .map((singleList) => BulkModel.fromJson(singleList.data()))
            .toList());
  }

  Stream<List<BulkModel>> getAllCompletedTasksforAnyone(String userID) {
    return FirebaseFirestore.instance
        .collection('bookCollection')
        .where('userID', isEqualTo: userID)
        .where('onDiscount', isEqualTo: true)
        // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((bookList) => bookList.docs
            .map((singleBook) => BulkModel.fromJson(singleBook.data()))
            .toList());
  }

  //Get All Incomplete Tasks
  Stream<List<BulkModel>> getAllIncompleteTasks(String userID) {
    return FirebaseFirestore.instance
        .collection('bulkCollection')
        .where('onDiscount', isEqualTo: false)
        .where('userID', isEqualTo: userID)
        // .orderBy('createdTime', descending: true)
        .snapshots()
        .map((taskList) => taskList.docs
            .map((singleList) => BulkModel.fromJson(singleList.data()))
            .toList());
  }

  Stream<List<BulkModel>> getAllInCompletedTasksforAnyone(String userID) {
    return FirebaseFirestore.instance
        .collection('bookCollection')
        .where('userID', isEqualTo: userID)
        // .orderBy('createdTime', descending: true)
        .where('onDiscount', isEqualTo: false)
        .snapshots()
        .map((bookList) => bookList.docs
            .map((singleBook) => BulkModel.fromJson(singleBook.data()))
            .toList());
  }
}
