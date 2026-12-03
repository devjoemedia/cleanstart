class MenuContent {
  const MenuContent({
    required this.title,
    required this.intro,
    required this.loading,
    required this.empty,
    required this.error,
    required this.retry,
    required this.unavailable,
  });

  final String title;
  final String intro;
  final String loading;
  final String empty;
  final String error;
  final String retry;
  final String unavailable;
}
