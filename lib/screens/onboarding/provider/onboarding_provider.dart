import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';

final buttonAnimationController = StateProvider<RiveAnimationController>((ref) {
  return OneShotAnimation("active", autoplay: false);
});

final isSignInDialogShownProvider = StateProvider<bool>((ref) {
  return false;
});