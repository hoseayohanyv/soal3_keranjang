import 'package:flutter/foundation.dart';

class CounterProvider extends ChangeNotifier {
  int _counter = 0;

  int get counter => _counter;

  void increment() {
    _counter++;
    notifyListeners(); // Memberitahu semua listener bahwa state telah berubah
  }

  void decrement() {
    _counter--;
    notifyListeners(); // Memberitahu semua listener bahwa state telah berubah
  }

  void reset() {
    _counter = 0;
    notifyListeners(); // Memberitahu semua listener bahwa state telah berubah
  }
}
