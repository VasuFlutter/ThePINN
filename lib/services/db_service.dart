class DbService {
  Future<void> savePhoneNumber(
      String phone,
      ) async {
    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "phone",
      phone,
    );
  }

  Future<String?> getPhoneNumber()
  async {
    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString(
      "phone",
    );
  }
}