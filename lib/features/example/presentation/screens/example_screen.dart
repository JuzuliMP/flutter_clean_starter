import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_starter/features/example/presentation/cubit/example_cubit.dart';
import 'package:flutter_clean_starter/shared/widgets/custom_button.dart';
import 'package:flutter_clean_starter/shared/widgets/loading_widget.dart';

class ExampleScreen extends StatelessWidget {
  const ExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Starter Template')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<ExampleCubit, ExampleState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Counter', style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '${state.counter}',
                        style: theme.textTheme.displaySmall,
                      ),
                      const SizedBox(width: 16),
                      CustomButton(
                        text: 'Increment',
                        onPressed: () =>
                            context.read<ExampleCubit>().increment(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('Sample List', style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  CustomButton(
                    text: 'Load Items',
                    onPressed: state.isLoading
                        ? null
                        : () => context.read<ExampleCubit>().loadSampleList(),
                    isLoading: state.isLoading,
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: state.isLoading
                        ? const LoadingWidget(message: 'Loading items...')
                        : ListView.separated(
                            itemCount: state.items.length,
                            separatorBuilder: (_, __) => const Divider(),
                            itemBuilder: (context, index) {
                              return ListTile(title: Text(state.items[index]));
                            },
                          ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'TODO: Replace this example with your first feature. '
                    'Keep the Cubit → UseCase → Repository wiring consistent with this template.',
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
