class SecurityAnalyzer {
  static List<Map<String, dynamic>> detectReusedPasswords(List passwords) {
    Map<String, List<String>> passwordGroups = {};

    for (var item in passwords) {
      final password = item['password'].toString();

      final site = item['site_name'].toString();

      passwordGroups.putIfAbsent(password, () => []);

      passwordGroups[password]!.add(site);
    }

    List<Map<String, dynamic>> reused = [];

    passwordGroups.forEach((password, sites) {
      if (sites.length > 1) {
        reused.add({
          'password': password,
          'count': sites.length,
          'sites': sites,
        });
      }
    });

    return reused;
  }

  static Map<String, int> calculateSecurityScore({
    required List passwords,
    required int reusedCount,
  }) {
    int score = 100;

    int weak = 0;

    int strong = 0;

    Set<String> unique = {};

    for (var item in passwords) {
      final password = item['password'].toString();

      unique.add(password);

      int strengthScore = 0;

      if (password.length >= 8) {
        strengthScore++;
      }

      if (password.length >= 12) {
        strengthScore++;
      }

      if (RegExp(r'[A-Z]').hasMatch(password)) {
        strengthScore++;
      }

      if (RegExp(r'[a-z]').hasMatch(password)) {
        strengthScore++;
      }

      if (RegExp(r'[0-9]').hasMatch(password)) {
        strengthScore++;
      }

      if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) {
        strengthScore++;
      }

      if (strengthScore <= 2) {
        weak++;
        score -= 15;
      } else if (strengthScore <= 4) {
        weak++;
        score -= 5;
      } else {
        strong++;
      }
    }

    score -= reusedCount * 20;

    if (score < 0) {
      score = 0;
    }

    return {
      'score': score,
      'weak': weak,
      'strong': strong,
      'unique': unique.length,
    };
  }
}
