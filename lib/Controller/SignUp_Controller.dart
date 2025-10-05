import 'package:shared_preferences/shared_preferences.dart';

class SignupController {
  String firstName = "";
  String lastName = "";
  String userName = "";
  String email = "";
  String phoneNumber = "";
  String password = "";

  Future setUserDataForSignup(Map<String, String> setData) async {
    final SharedPreferences setsharedPreferencesforsignup =
        await SharedPreferences.getInstance();

    await setsharedPreferencesforsignup.setString(
      "firstName",
      setData['firstName'] ?? "",
    );
    await setsharedPreferencesforsignup.setString(
      "lastName",
      setData['lastName'] ?? "",
    );
    await setsharedPreferencesforsignup.setString(
      "userName",
      setData['userName'] ?? "",
    );
    await setsharedPreferencesforsignup.setString(
      "email",
      setData['email'] ?? "",
    );
    await setsharedPreferencesforsignup.setString(
      "phoneNumber",
      setData['phoneNumber'] ?? "",
    );
    await setsharedPreferencesforsignup.setString(
      "password",
      setData['password'] ?? "",
    );
  }

  Future getUserDataForSignup() async {
    final SharedPreferences getsharedPreferencesforsignup =
        await SharedPreferences.getInstance();

    firstName =
        await getsharedPreferencesforsignup.getString("firstName") ?? "";
    lastName = await getsharedPreferencesforsignup.getString("lastName") ?? "";
    userName = await getsharedPreferencesforsignup.getString("userName") ?? "";
    email = await getsharedPreferencesforsignup.getString("email") ?? "";
    phoneNumber =
        await getsharedPreferencesforsignup.getString("phoneNumber") ?? "";
    password = await getsharedPreferencesforsignup.getString("password") ?? "";
  }
}
