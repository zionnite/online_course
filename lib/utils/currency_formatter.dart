import 'package:currency_symbols/currency_symbols.dart';
import 'package:simple_currency_format/simple_currency_format.dart';

class CurrencyFormatter {
  static getCurrencyFormatter({required String amount}) {
    final String NGN = cSymbol("NGN");
    if (amount.toString() == null || amount.toString() == '' || amount.toString() == 'false') {
      return NGN + currencyFormat(int.parse('0'), locale: 'en_US', symbol: "");
    } else {
      var disAmount = BigInt.from(double.parse(amount)).toDouble();
      return NGN + currencyFormat(disAmount, locale: 'en_US', symbol: "");
    }
  }

  static getCurrencyFormatterDecimal({required String amount}) {
    final String NGN = cSymbol("NGN");
    if (amount.toString() == null || amount.toString() == '' || amount.toString() == 'false') {
      return NGN + currencyFormat(int.parse('0'), locale: 'en_US', symbol: "");
    } else {
      double disAmount = double.parse(amount);
      return NGN + currencyFormat(disAmount, locale: 'en_US', symbol: "");
    }
  }
}
