import 'package:hooks_riverpod/hooks_riverpod.dart';

final incomingCallOverlayProvider =
    StateNotifierProvider<IncomingCallOverlayNotifier, bool>((ref) {
  return IncomingCallOverlayNotifier();
});

class IncomingCallOverlayNotifier extends StateNotifier<bool> {
  IncomingCallOverlayNotifier() : super(false);

  void show() => state = true;
  void hide() => state = false;
}
