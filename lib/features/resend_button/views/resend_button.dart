import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/resend_cubit.dart';
import '../cubit/resend_state.dart';

class ResendButton extends StatelessWidget {
  const ResendButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocProvider(
          create: (_) => ResendCubit(),
          child: BlocBuilder<ResendCubit, ResendState>(
            builder: (context, state) {
              final cubit = context.read<ResendCubit>();

              if (state is ResendRunningState) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: null, // Disabled
                      child: const Text("Resend Code"),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "in ${state.remainingSeconds}s",
                      style: const TextStyle(fontSize: 16, color: Colors.green),
                    ),
                  ],
                );
              } else {
                return TextButton(
                  onPressed: () {
                    cubit.startTimer();
                  },
                  child: const Text(
                    "Resend Code",
                    style: TextStyle(fontSize: 16, color: Colors.green),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
