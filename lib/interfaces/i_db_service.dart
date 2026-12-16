abstract class IDbService {
  Future<void> savePhoneNumber(
      String phone,
      );

  Future<String?> getPhoneNumber();

  Future<void> clearPhoneNumber();
}