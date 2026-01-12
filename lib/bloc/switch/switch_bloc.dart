import 'package:bloc/bloc.dart';
import 'package:bloc_project/bloc/switch/switch_event.dart';
import 'package:bloc_project/bloc/switch/switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent, SwitchState>{
  SwitchBloc() : super (SwitchState()){
    on<EnableOrDisableNotification>(_enableOrDisableNotification);
    on<SliderEvent>(_sliderEvent);
  }

  void _enableOrDisableNotification(EnableOrDisableNotification events, Emitter<SwitchState> emit){
    emit(state.copyWitch(isSwitch: !state.isSwitch));
  }
  void _sliderEvent(SliderEvent events, Emitter<SwitchState> emit){
    emit(state.copyWitch(slider: events.slider));
  }
}