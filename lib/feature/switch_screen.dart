import 'package:bloc_project/bloc/switch/switch_bloc.dart';
import 'package:bloc_project/bloc/switch/switch_event.dart';
import 'package:bloc_project/bloc/switch/switch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchScreen extends StatefulWidget {
  const SwitchScreen({super.key});

  @override
  State<SwitchScreen> createState() => _SwitchScreenState();
}

class _SwitchScreenState extends State<SwitchScreen> {
  @override
  Widget build(BuildContext context) {
    print("Build");
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Text("Notification", style: TextStyle(fontSize: 30)),
              BlocBuilder<SwitchBloc, SwitchState>(
                buildWhen: (previous, current)=> previous.isSwitch != current.isSwitch,
                builder: (context, state) {
                  debugPrint("Notification");
                  return Switch(value: state.isSwitch, onChanged: (newVal) {
                    context.read<SwitchBloc>().add(EnableOrDisableNotification());
                  });
                },
              )
            ],
          ),

          BlocBuilder<SwitchBloc, SwitchState>(
            buildWhen: (previous, current)=> previous.slider != current.slider,
            builder: (context, state) {
              debugPrint("Slider");
              return Container(
                height: 300,
                width: MediaQuery.of(context).size.width,
                color: Colors.red.withValues(alpha: state.slider),
              );
            },
          ),

          BlocBuilder<SwitchBloc, SwitchState>(
              builder: (context, state) {
                return Slider(value: state.slider, onChanged: (val) {
                  context.read<SwitchBloc>().add(SliderEvent(slider: val));
                });
              })
        ],
      ),
    );
  }
}
