import 'pdfReader.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType){
          return MaterialApp(
            builder: (context, child){
              return child!;
            },
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                brightness: Brightness.light,
                primaryColor: Colors.red,
                appBarTheme: AppBarTheme(
                  backgroundColor: Colors.red,
                  centerTitle: true,
                ),
                elevatedButtonTheme: ElevatedButtonThemeData(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    )
                )),
            title: 'Flutter App',
            home: Booklist(),
          );
        }
    );
  }
}
