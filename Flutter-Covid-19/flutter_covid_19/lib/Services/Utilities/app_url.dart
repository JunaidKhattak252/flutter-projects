class AppUrl {
  // this is our base URL
  static const String baseUrl = "https://disease.sh/v3/covid-19/";

  //fetch world + countries covid list
  static const String worldStatesApi = baseUrl + 'all';
  static const String countriesList = baseUrl + 'countries';
}
