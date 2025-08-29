import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app/core/di/service_locator.dart';
import 'package:news_app/features/presentation/cubit/news_list/news_list_cubit.dart';
import 'package:news_app/features/presentation/pages/news_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  print("DEBUG: NEWS_API_KEY => ${dotenv.env['NEWS_API_KEY']}");
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter News App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: BlocProvider(
        create: (context) => sl<NewsListCubit>(),
        child: const NewsListPage(),
      ),
    );
  }
}
