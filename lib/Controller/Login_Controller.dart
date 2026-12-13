
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController {
  String userEmamil = "";
  String userID = "";
  bool isLoggedin = false;

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Email and Password Login
  Future<UserCredential> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    UserCredential userCredential =
        await _firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    Map<String, dynamic> loginData = {
      "userEmail": userCredential.user!.email ?? email.trim(),
      "userID": userCredential.user!.uid,
      "isLoggedin": true,
    };

    await setUserData(loginData);

    return userCredential;
  }

  // Save login information locally.
  Future<void> setUserData(
      Map<String, dynamic> setdatamap) async {
    SharedPreferences preferences =
        await SharedPreferences.getInstance();

    await preferences.setString(
      "userEmail",
      setdatamap['userEmail'] ?? "",
    );

    await preferences.setString(
      "userID",
      setdatamap['userID'] ?? "",
    );

    await preferences.setBool(
      "isLoggedin",
      setdatamap['isLoggedin'] ?? false,
    );
  }

  // Retrieve saved login information.
  Future<void> getUserData() async {
    SharedPreferences preferences =
        await SharedPreferences.getInstance();

    userEmamil = preferences.getString("userEmail") ?? "";
    userID = preferences.getString("userID") ?? "";
    isLoggedin = preferences.getBool("isLoggedin") ?? false;
  }

  // Logout.
  Future<void> logout() async {
    await _firebaseAuth.signOut();
    await clearUserData();
  }

  // Clear local login information.
  Future<void> clearUserData() async {
    SharedPreferences preferences =
        await SharedPreferences.getInstance();

    await preferences.remove("userEmail");
    await preferences.remove("userID");
    await preferences.remove("isLoggedin");

    userEmamil = "";
    userID = "";
    isLoggedin = false;
  }
}
