import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';

class DualCounterScreen extends StatelessWidget {
  const DualCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Flutter Demo Home Page')),
        body: SafeArea(
          child: Center(
            child: BlocBuilder<CounterCubit, CounterState>(
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('You have pushed the button this many times.'),
                    const SizedBox(height: 24),

                    // القيم
                    Text(
                      'A: ${state.a}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'B: ${state.b}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // شبكة الأزرار ( + + / - - )
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        children: [
                          _circleBtn(
                            context,
                            label: '+',
                            onTap: () => context.read<CounterCubit>().incA(),
                          ),
                          _circleBtn(
                            context,
                            label: '+',
                            onTap: () => context.read<CounterCubit>().incB(),
                          ),
                          _circleBtn(
                            context,
                            label: '−',
                            onTap: () => context.read<CounterCubit>().decA(),
                          ),
                          _circleBtn(
                            context,
                            label: '−',
                            onTap: () => context.read<CounterCubit>().decB(),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () => context.read<CounterCubit>().reset(),
                      child: const Text('Reset'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(
    BuildContext context, {
    required String label,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(22),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}
