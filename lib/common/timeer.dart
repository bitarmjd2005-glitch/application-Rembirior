import 'dart:async';

class TimerCountDown {
  static void startcountdown(int timeleft) {
    Timer.periodic(Duration(seconds: 60), (timer) {
      if (timeleft > 0) {
        timeleft--;
      }
      else {timer.cancel();}
    });
  }
}
