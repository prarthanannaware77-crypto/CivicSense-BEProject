import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupController {
  String firstName = "";
  String lastName = "";
  String userName = "";
  String email = "";
  String phoneNumber = "";

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<bool> setUserDataForSignup(Map<String, String> setData) async {
    try {
      firstName = setData['firstName']?.trim() ?? "";
      lastName = setData['lastName']?.trim() ?? "";
      userName = setData['userName']?.trim() ?? "";
      email = setData['email']?.trim() ?? "";
      phoneNumber = setData['phoneNumber']?.trim() ?? "";

      String password = setData['password'] ?? "";

      // Step 1: Create account in Firebase Authentication.
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      String userID = userCredential.user!.uid;

      // Step 2: Store profile information in Firestore.
      await _firebaseFirestore.collection('users').doc(userID).set({
        "userID": userID,
        "firstName": firstName,
        "lastName": lastName,
        "userName": userName,
        "email": email,
        "phoneNumber": phoneNumber,
        "role": "user",
        "createdAt": FieldValue.serverTimestamp(),
      });

      return true;
    } on FirebaseAuthException {
      rethrow;
    } catch (e) {
      print("Registration Error: $e");
      rethrow;
    }
  }

  Future<void> getUserDataForSignup() async {
    User? user = _firebaseAuth.currentUser;

    if (user == null) return;

    DocumentSnapshot userData =
        await _firebaseFirestore.collection('users').doc(user.uid).get();

    if (userData.exists) {
      Map<String, dynamic> data = userData.data() as Map<String, dynamic>;

      firstName = data['firstName'] ?? "";
      lastName = data['lastName'] ?? "";
      userName = data['userName'] ?? "";
      email = data['email'] ?? "";
      phoneNumber = data['phoneNumber'] ?? "";
    }
  }
}
