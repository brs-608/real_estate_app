import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'getting_property_event.dart';
part 'getting_property_state.dart';

class GettingPropertyBloc extends Bloc<GettingPropertyEvent, GettingPropertyState> {
  GettingPropertyBloc() : super(GettingPropertyInitial()) {
    on<GettingPropertyEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<GetAllProperty>((event,emit){

    });
  }
}
