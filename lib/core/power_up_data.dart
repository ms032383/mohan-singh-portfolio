import 'providers.dart';

/// Data model for Power-Up category: tech stack nodes + related projects.
class PowerUpData {
  final PowerUpCategory category;
  final String label;
  final List<String> techStack;
  final List<String> relatedProjects;
  final String accentColorName;

  const PowerUpData({
    required this.category,
    required this.label,
    required this.techStack,
    required this.relatedProjects,
    this.accentColorName = 'electricCyan',
  });
}

/// Mapping of Power-Up categories to tech stack and related projects.
const Map<PowerUpCategory, PowerUpData> powerUpDataMap = {
  PowerUpCategory.mobile: PowerUpData(
    category: PowerUpCategory.mobile,
    label: 'Mobile App (Android/iOS)',
    techStack: ['Flutter', 'Dart', 'Python', 'Supabase'],
    relatedProjects: ['AuditTrace AI', 'CoalSafe IoT'],
  ),
  PowerUpCategory.website: PowerUpData(
    category: PowerUpCategory.website,
    label: 'Website',
    techStack: ['Flutter Web', 'Firebase', 'Three.js'],
    relatedProjects: ['Personal Portfolio (ZA EYN)'],
  ),
  PowerUpCategory.webapp: PowerUpData(
    category: PowerUpCategory.webapp,
    label: 'Webapp',
    techStack: ['Flutter', 'Node.js', 'Firebase', 'D3.js'],
    relatedProjects: ['GraphPath Visualizer'],
  ),
  PowerUpCategory.aiModel: PowerUpData(
    category: PowerUpCategory.aiModel,
    label: 'AI Model',
    techStack: ['PyTorch', 'Transformers', 'LangChain'],
    relatedProjects: ['Reasoning Terminal', 'AuditTrace AI'],
  ),
  PowerUpCategory.ml: PowerUpData(
    category: PowerUpCategory.ml,
    label: 'ML',
    techStack: ['scikit-learn', 'TensorFlow', 'Pandas'],
    relatedProjects: ['Sentiment Heatmap UI'],
  ),
  PowerUpCategory.deepLearning: PowerUpData(
    category: PowerUpCategory.deepLearning,
    label: 'Deep Learning',
    techStack: ['PyTorch', 'Keras', 'CNNs'],
    relatedProjects: ['GraphPath Visualizer'],
  ),
};

/// Maps project names (from Power-Ups) to dashboard routes.
const Map<String, String> projectToRouteMap = {
  'AuditTrace AI': '/visualizer',
  'CoalSafe IoT': '/ailab',
  'Personal Portfolio (ZA EYN)': '/',
  'GraphPath Visualizer': '/ailab',
  'Reasoning Terminal': '/terminal',
  'Sentiment Heatmap UI': '/ailab',
};
