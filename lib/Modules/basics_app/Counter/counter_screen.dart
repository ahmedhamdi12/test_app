import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/Modules/basics_app/Counter/cubit/cubit.dart';
import 'package:test_app/Modules/basics_app/Counter/cubit/states.dart';

class CounterScreen extends StatelessWidget {
 const  CounterScreen({super.key});

 
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CounterCubit(),
      
      child: BlocConsumer<CounterCubit, CounterStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
          appBar: AppBar(title: Text('Counter')),
        
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () {
                      CounterCubit.get( context).minus();
                    },
                    child: Text('Minus'),
                  ),
        
                  SizedBox(width: 20.0),
                  Text(
                    '${CounterCubit.get(context).counter}',
                    style: TextStyle(fontSize: 60.0, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 20.0),
                  TextButton(
                    onPressed: () {
                      CounterCubit.get(context).plus();
                      
                      
                    },
                    child: Text('Plus'),
                  ),
                ],
              ),
            ),
          ),
        );
        },
       
      ),
    );
  }
}

