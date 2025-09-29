import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:main_flu/core/injector/injector.dart' as di;
import 'package:main_flu/presentation/bloc/home/home_page.dart';
import 'package:main_flu/presentation/bloc/home/home_page_v2.dart';
import 'package:main_flu/presentation/bloc/product_bloc.dart';
import 'package:main_flu/presentation/onboard/bloc/onboard_bloc.dart';
import 'package:main_flu/presentation/onboard/onboard_page.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      splitScreenMode: true,
      minTextAdapt: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => di.sl<ProductBloc>()..add(FetchProductEvent())),
          BlocProvider(create: (_) => di.sl<OnboardBloc>()..add(FetchOnboardEvent())),
        ],
        child: MaterialApp(
          home: OnboardPage(),
        ),
      ),
    );
  }
}
