import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:revbankapp/presentation/screens/pages/tabscreen_provider.dart';

import 'core/theme/custom_typography.dart';
import 'presentation/screens/onboard/starterpage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyAppProviders());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  

  bool isDarkModeEnabled = false;

    @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) {
        return KeyboardDismissOnTap(
          child: MaterialApp(
            title: 'RevBank',
            debugShowCheckedModeBanner: false,
            theme: isDarkModeEnabled
                ? CustomTypography.darkThemeDataModifications
                : CustomTypography.themeDataModifications,
            themeMode: ThemeMode.system,
              
            home: const StarterSplashScreen(),
            
            
          ),
        );
      },
    );
  }
}




class MyAppProviders extends StatelessWidget {
  const MyAppProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [  
        ChangeNotifierProvider(create: (_) => TabScreenNotifier()),
        
     
      ],
    
   child:MyApp  ());
  }
}
