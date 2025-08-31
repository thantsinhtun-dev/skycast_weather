enum TempUnitType {
  celsius,
  fahrenheit;

  String get symbol {
    switch (this) {
      case TempUnitType.celsius:
        return '°C';
      case TempUnitType.fahrenheit:
        return '°F';
    }
  }
}
