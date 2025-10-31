import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_holder_event.dart';
part 'home_holder_state.dart';

class HomeHolderBloc extends Bloc<HomeHolderEvent, HomeHolderState> {
  HomeHolderBloc() : super(HomeHolderState()) {
    on<IndexChangeEvent>(changeIndex);
  }

  changeIndex(IndexChangeEvent event, Emitter<HomeHolderState> emit) {
    emit(state.copyWith(index: event.index));
  }
}
