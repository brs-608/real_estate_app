// import 'package:burmic_real_state/cubits/testing_cubits/testing_cubit.dart';
import 'package:burmic_real_state/cubits/testing_cubits/CounterCubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'blocs/testing_blocs/counter_bloc.dart';


class TestingScreen extends StatelessWidget {
  // const TestingScreen({super.key});
  // final myCubit = TestingCubit();
  @override
  Widget build(BuildContext context) {
    final counterCubit = BlocProvider.of<CounterCubit>(context);
    final counterBloc = BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      body: Center(
        child: BlocBuilder<CounterBloc, int>(
        builder: (context, state) {
           return Text("${state}",style: GoogleFonts.poppins(fontSize: 24),);
        },
      )
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: (){
            counterBloc.add(IncrementCounter());
          },child: Text("+"),),
          FloatingActionButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>SubtractTester()));
          },child: Text("-"),),
        ],
      ),
    );
  }
}

class SubtractTester extends StatelessWidget {
  // const SubtractTester({super.key});

  @override
  Widget build(BuildContext context) {
    final counterCubit = BlocProvider.of<CounterCubit>(context);
    final counterBloc = BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back),),
      ),
      body: Center(
        child: IconButton(onPressed: (){
          counterBloc.add(DecrementCounter());
        }, icon: Icon(Icons.exposure_minus_1)),
      ),
    );
  }
}
