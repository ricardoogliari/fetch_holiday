import 'package:myapp/service/rest_client.dart';
import 'package:myapp/repository/holidays_repository.dart';
import 'package:myapp/viewmodel/holidays_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (context) => RestClient(Dio())),
        Provider(
          create: (context) =>
              HolidaysRepositoryImpl(restClient: context.read()),
        ),
        Provider(
          create: (context) =>
              HolidaysViewmodel(booksRepository: context.read()),
        ),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  late HolidaysViewmodel viewModel;

  @override
  Widget build(BuildContext context) {
    viewModel = context.read();
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: ListenableBuilder(
            listenable: viewModel,
            builder: (context, _) {
              if (viewModel.holidays == null) {
                return Center(child: CircularProgressIndicator());
              } else {
                return ListView.builder(
                  itemCount: viewModel.holidays!.holidays.length,
                  itemBuilder: (context, index) {
                    final book = viewModel.holidays!.holidays[index];

                    DateTime data = DateTime.parse(book.date);
                    DateFormat formatador = DateFormat('dd/MM/yyyy');

                    return ListTile(
                      title: Text(book.name),
                      subtitle: Text(formatador.format(data)),
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
