import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NeuralAgentMood {
  idle,
  thinking,
  loving,
  caring,
  pookie,
  pet,
  talking,
  typing,
}

final agentMoodProvider = StateProvider<NeuralAgentMood>((ref) => NeuralAgentMood.idle);
final terminalCommandProvider = StateProvider<String?>((ref) => null);

enum PowerUpCategory {
  mobile,
  website,
  webapp,
  aiModel,
  ml,
  deepLearning,
}

final selectedPowerUpProvider = StateProvider<PowerUpCategory?>((ref) => null);

/// Request navigation from Terminal or other widgets. Dashboard listens and handles.
class NavigationRequest {
  final String route;
  final PowerUpCategory? powerUpCategory;
  const NavigationRequest({required this.route, this.powerUpCategory});
}
final navigationRequestProvider = StateProvider<NavigationRequest?>((ref) => null);

/// Current dashboard path for character contextual hints.
final currentPathProvider = StateProvider<String>((ref) => '/');
