import 'package:animated_intro/screens/onboarding/provider/onboarding_provider.dart';
import 'package:animated_intro/screens/onboarding/widgets/custom_sign_in_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';

class AnimatedButton extends ConsumerWidget {
  const AnimatedButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final buttonController = ref.watch(buttonAnimationController);

    return GestureDetector(
      onTap: () async {
        ref.read(buttonAnimationController.notifier).state.isActive = true;

        await Future.delayed(const Duration(milliseconds: 800), () {
          if (context.mounted) {
            customSignInDialog(context, ref);
            ref.read(isSignInDialogShownProvider.notifier).state = true;
          }
        });
      },
      child: SizedBox(
        height: 64,
        width: 260,
        child: Stack(
          children: [
            RiveAnimation.asset(
              'assets/rive_assets/button.riv',
              controllers: [buttonController],
            ),
            Positioned.fill(
              top: 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.arrow_right),
                  SizedBox(width: 8),
                  Text(
                    "Start the course",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
