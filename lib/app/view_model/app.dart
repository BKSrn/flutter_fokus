import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:fokus/app/shared/enums/timer_type.dart';
import 'package:fokus/app/shared/utils/app_config.dart';
import 'package:fokus/app/view/pages/home_page.dart';
import 'package:fokus/app/view/pages/timer_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/home',
      routes: { // Navegação nomeada ou seja através de rotas que sao chaves de um map com um valor de alguma tela
        '/home': (context) => new HomePage(),
        '/timer': (context) => new TimerPage(
            timerType: (ModalRoute.of(context)!.settings.arguments as TimerType?) ?? TimerType.focus
        ),
      },
      title: AppConfig.appTitle,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.unboundedTextTheme(),
      ),
    );

  }

}
