class WeatherModel {
  String cityName;
  double temperature;
  String description;
  String icon;
  double tempMin;
  double tempMax;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.tempMin,
    required this.tempMax,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
        cityName: json["name"],
        temperature: json["main"]["temp"]?.toDouble(),
        description: json["weather"][0]["description"],
        icon: json["weather"][0]["icon"],
        tempMin: json["main"]["temp_min"]?.toDouble(),
        tempMax: json["main"]["temp_max"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "name": cityName,
        "main": {
          "temp": temperature,
          "temp_min": tempMin,
          "temp_max": tempMax,
        },
        "weather": [
          {
            "description": description,
            "icon": icon,
          }
        ],
      };
}
