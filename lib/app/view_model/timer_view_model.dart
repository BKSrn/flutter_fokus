import 'dart:async';

import 'package:flutter/material.dart';

class TimerViewModel extends ChangeNotifier {
  bool isPlaying = false;
  Timer? timer;
  Duration duration = Duration.zero;


  void startTimer(int initialMinutes, ValueNotifier<bool> isPaused) {
    this.isPlaying = true;
    super.notifyListeners();

    timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
      if (isPaused.value == true) return;

      if (duration.inMinutes < initialMinutes) {
        duration += new Duration(seconds: 1);
        super.notifyListeners();
      }else {
        stopTimer();
      }

    });

    super.notifyListeners();
  }

  void stopTimer() {
    this.duration = Duration.zero;
    this.isPlaying = false;

    this.timer?.cancel();
    super.notifyListeners();
  }

}

