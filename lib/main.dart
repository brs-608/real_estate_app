import 'package:burmic_real_state/blocs/testing_blocs/counter_bloc.dart';
import 'package:burmic_real_state/cubits/testing_cubits/CounterCubit.dart';
import 'package:burmic_real_state/testing_screen.dart';
import 'package:burmic_real_state/views/home/home.dart';
import 'package:burmic_real_state/views/home/search_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  runApp(BurmicRealState());
}

class BurmicRealState extends StatelessWidget {
  const BurmicRealState({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => CounterBloc()),
      ],
      child: MaterialApp(
        // theme: ThemeData.dark(),
        // showPerformanceOverlay: true,
        debugShowCheckedModeBanner: false,
        home: SearchResult()
      ),
    );
  }
}
