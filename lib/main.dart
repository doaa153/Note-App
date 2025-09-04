import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/screens/splash_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'constants.dart';
import 'cubits/notes_cubit/cubit/notes_cubit.dart';
import 'models/note_model.dart';
import 'my_bloc_observer.dart';

void main() async{
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(noteBoxKey);
  Bloc.observer = MyBlocObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(context)=> NotesCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark
        ),
        home: SplashScreen(),
      ),
    );
  }
}