String formatNumber(double value){
  if(value == value.roundToDouble()){
    return value.toInt().toString();

  }
  return value.toStringAsFixed(1);

}
String formatKwh(double wh){
  return '${(wh /  1000).toStringAsFixed(2)} KWh';
}