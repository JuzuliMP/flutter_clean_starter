import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'example_state.dart';

class ExampleCubit extends Cubit<ExampleState> {
  ExampleCubit() : super(const ExampleState());

  void increment() {
    emit(state.copyWith(counter: state.counter + 1));
  }

  Future<void> loadSampleList() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    await Future.delayed(const Duration(milliseconds: 600));
    emit(
      state.copyWith(
        isLoading: false,
        items: List.generate(10, (index) => 'Item ${index + 1}'),
      ),
    );
  }
}
