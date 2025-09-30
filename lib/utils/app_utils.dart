class AppUtils{
  String fixImageUrl(String url) {
    if (url.contains("10.165.245.19")) {
      return url.replaceFirst("10.172.247.119", "10.0.2.2");
    }
    return url;
  }

}