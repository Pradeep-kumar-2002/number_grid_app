enum NumberRule {
  odd,
  even,
  prime,
  fibonacci,
}

extension NumberRuleExtension on NumberRule {
  String get displayName {
    switch (this) {
      case NumberRule.odd:
        return 'Odd Numbers';
      case NumberRule.even:
        return 'Even Numbers';
      case NumberRule.prime:
        return 'Prime Numbers';
      case NumberRule.fibonacci:
        return 'Fibonacci Numbers';
    }
  }

  bool matches(int number) {
    switch (this) {
      case NumberRule.odd:
        return number % 2 != 0;
      case NumberRule.even:
        return number % 2 == 0;
      case NumberRule.prime:
        return _isPrime(number);
      case NumberRule.fibonacci:
        return _isFibonacci(number);
    }
  }

  bool _isPrime(int number) {
    if (number < 2) return false;
    if (number == 2) return true;
    if (number % 2 == 0) return false;
    
    // Optimized prime checking
    for (int i = 3; i * i <= number; i += 2) {
      if (number % i == 0) return false;
    }
    return true;
  }

  bool _isFibonacci(int number) {
    if (number < 0) return false;
    
    // A number is Fibonacci if (5*n^2 + 4) or (5*n^2 - 4) is a perfect square
    int square1 = 5 * number * number + 4;
    int square2 = 5 * number * number - 4;
    
    return _isPerfectSquare(square1) || _isPerfectSquare(square2);
  }

  bool _isPerfectSquare(int number) {
    if (number < 0) return false;
    int sqrt = (number).round();
    return sqrt * sqrt == number;
  }
}