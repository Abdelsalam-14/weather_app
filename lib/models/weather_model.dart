class WeatherModel {
  final String cityName;
  final String date;
  final String image;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String condition;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.image,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
  });

  factory WeatherModel.fromjson(json) {
    final current = json["current"];
    final forecast = json["forecast"]["forecastday"][0]["day"];
    return WeatherModel(
      cityName: json["location"]["name"],
      date: current["last_updated"],
      temp: forecast["avgtemp_c"],
      maxTemp: forecast["maxtemp_c"],
      minTemp: forecast["mintemp_c"],
      condition: forecast["condition"]["text"],
      image: forecast["condition"]["icon"],
    );
  }
}
