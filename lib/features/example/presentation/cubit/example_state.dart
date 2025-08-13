part of 'example_cubit.dart';

class ExampleState extends Equatable {
  final int counter;
  final bool isLoading;
  final List<String> items;
  final String? errorMessage;

  const ExampleState({
    this.counter = 0,
    this.isLoading = false,
    this.items = const [],
    this.errorMessage,
  });

  ExampleState copyWith({
    int? counter,
    bool? isLoading,
    List<String>? items,
    String? errorMessage,
  }) {
    return ExampleState(
      counter: counter ?? this.counter,
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [counter, isLoading, items, errorMessage];
}
