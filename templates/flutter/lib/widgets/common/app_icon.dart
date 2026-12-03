import '{{material}}';

// Content refers to icons by name; this is the only place names become glyphs.
enum IconName {
  arrowRight(Icons.arrow_forward),
  alert(Icons.error_outline);

  const IconName(this.data);

  final IconData data;
}

class AppIcon extends StatelessWidget {
  const AppIcon(this.name, {super.key, this.size, this.color});

  final IconName name;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Icon(name.data, size: size, color: color),
    );
  }
}
