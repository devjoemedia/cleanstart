String formatPrice(double value, {String symbol = '£'}) =>
    '$symbol${value.toStringAsFixed(2)}';
