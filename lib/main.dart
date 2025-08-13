import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_starter/core/constants/app_constants.dart';
import 'package:flutter_clean_starter/core/routing/app_router.dart';
import 'package:flutter_clean_starter/core/storage/storage_service.dart';
import 'package:flutter_clean_starter/shared/theme/app_theme.dart';
import 'package:flutter_clean_starter/features/example/presentation/cubit/example_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.instance;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExampleCubit>(
      create: (_) => ExampleCubit(),
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
