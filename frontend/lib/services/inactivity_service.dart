import 'dart:async';

class InactivityService {

  static final InactivityService _instance =
      InactivityService._internal();

  factory InactivityService() =>
      _instance;

  InactivityService._internal();

  Timer? _timer;

  VoidCallback? onTimeout;

  void startTimer() {

    stopTimer();

    _timer = Timer(
      const Duration(
        seconds: 60,
      ),
      () {
        if (onTimeout != null) {
          onTimeout!();
        }
      },
    );
  }

  void resetTimer() {
    startTimer();
  }

  void stopTimer() {
    _timer?.cancel();
  }
}

typedef VoidCallback = void Function();