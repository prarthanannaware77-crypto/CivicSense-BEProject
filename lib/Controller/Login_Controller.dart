import 'package:shared_preferences/shared_preferences.dart';

class LoginController {
  String userEmamil = "";
  String userID = "";
  bool isLoggedin = false;

  void setUserData(Map<String, dynamic> setdatamap) async {
    SharedPreferences setDatasharedPreferences =
        await SharedPreferences.getInstance();
    await setDatasharedPreferences.setString(
      "userEmail",
      setdatamap['userEmail'],
    );
    await setDatasharedPreferences.setString("userID", setdatamap['userID']);
    await setDatasharedPreferences.setBool(
      "isLoggedin",
      setdatamap['isLoggedin'],
    );
  }

  Future getUserData() async {
    SharedPreferences getDatasharedPreferences =
        await SharedPreferences.getInstance();

    userEmamil = await getDatasharedPreferences.getString("userEmail") ?? "";
    userID = await getDatasharedPreferences.getString("userID") ?? "";
    isLoggedin = await getDatasharedPreferences.getBool("isLoggedin") ?? false;
  }
}
