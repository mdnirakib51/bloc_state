import 'package:bloc_project/bloc/counter/counter_bloc.dart';
import 'package:bloc_project/bloc/counter/counter_event.dart';
import 'package:bloc_project/bloc/counter/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    print("Build");
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              print("Bloc Build");
              return Text(state.counter.toString(), style: TextStyle(fontSize: 30));
            },
          ),

          SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<CounterBloc>().add(IncrementCounter());
                    },
                  child: Text("Add"),
                ),
              ),

              SizedBox(width: 20),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(DecrementCounter());
                  },
                  child: Text("Remove"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
