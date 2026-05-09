class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = "https://69eb77f097482ad5c527bf56.mockapi.io";

  // 🔹 Base Resource
  static const String users = "$baseUrl/users";

  // 🔹 Logical Endpoints
  static String register() => users; // POST
  static String login(String phone, String password) =>
      "$users?phone=$phone&password=$password";

  //==================questionnaires============
  // static const String questionnaires = "$baseUrl/questionnaires";
}
