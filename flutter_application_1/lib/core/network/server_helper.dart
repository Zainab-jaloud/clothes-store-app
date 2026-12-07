class ServerHelpers {
  static Map<String, String> getHeaders({
    bool requiredNoToken = false,
    String? token,
  }) {
    return requiredNoToken
        ? {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          }
        : {
            "Content-Type": "application/json",
            "Accept": "application/json"
          };
  }
}