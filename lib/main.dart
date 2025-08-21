import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'data/repositories/crypto_repository.dart';
import 'presentation/bloc/crypto_bloc.dart';
import 'presentation/pages/crypto_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 840), 
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Crypto App',
          home: RepositoryProvider(
            create: (context) => CryptoRepository(
              Dio()
                ..options.baseUrl = 'https://rest.coincap.io/v3'
                ..options.connectTimeout = const Duration(seconds: 10)
                ..options.receiveTimeout = const Duration(seconds: 10),
            ),
            child: BlocProvider(
              create: (context) => CryptoBloc(
                cryptoRepository: RepositoryProvider.of<CryptoRepository>(context),
              )..add(LoadCryptoEvent()),
              child: const CryptoListPage(),
            ),
          ),
        );
      },
    );
  }
}