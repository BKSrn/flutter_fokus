import 'package:flutter/material.dart';
import 'package:fokus/app/view_model/timer_view_model.dart';

import '../../shared/utils/app_config.dart';

class TimerWidget extends StatefulWidget {
  final int initialMinutes;

  const TimerWidget({super.key, required this.initialMinutes});

  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  final timerViewModel = new TimerViewModel();
  final isPausedNotifier = new ValueNotifier<bool>(false);

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timerViewModel.stopTimer();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 40),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color.fromRGBO(20, 68, 128, 0.5),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
            color: const
            Color(0xff144480), width: 2
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Timer
          new AnimatedBuilder(
            animation: timerViewModel,
            builder: (context, child) {
              final duration = timerViewModel.duration;

              return Text(
                "${duration.inMinutes.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}",
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'monospace',
                ),
              );
            },
          ),
          const SizedBox(height: 40),

          // Botões de controle
          SizedBox(
            width: double.infinity,
            height: 56,
            child: new ListenableBuilder(
              listenable: timerViewModel,
              builder: (context, child) {
                bool isPlaying = timerViewModel.isPlaying;

                return new ElevatedButton(
                  onPressed: () {
                    if (isPlaying) {
                      timerViewModel.stopTimer();
                    } else {
                      timerViewModel.startTimer(widget.initialMinutes, isPausedNotifier);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isPlaying == true ? Colors.red : AppConfig.buttonColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                          isPlaying ? Icons.stop : Icons.play_arrow,
                          color: AppConfig.backgroundColor
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isPlaying == true ? "Parar" : "Iniciar",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppConfig.backgroundColor,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(
            height: 20,
          ),

          ValueListenableBuilder(
            valueListenable: isPausedNotifier,
            builder: (context, value, child) {
              return new ListenableBuilder(
                  listenable: timerViewModel,
                  builder: (context, child) {
                    if (!timerViewModel.isPlaying) return SizedBox.shrink();

                    return SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          isPausedNotifier.value = !value;
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConfig.buttonColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                                value ? Icons.play_arrow : Icons.pause,
                                color: Colors.green
                            ),
                            const SizedBox(width: 10),
                            Text(
                              value ? "Despausar" : "Pausar",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppConfig.backgroundColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                  },
              );
            },
          ),
        ],
      ),
    );

  }

}
