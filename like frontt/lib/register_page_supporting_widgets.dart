part of 'register.dart';

// ── Supporting widgets ────────────────────────────────────────────────────────

class _AvatarGridItem extends StatefulWidget {
  final String avatarName;
  final String avatarPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _AvatarGridItem(
      {required this.avatarName,
      required this.avatarPath,
      required this.isSelected,
      required this.onTap});

  @override
  State<_AvatarGridItem> createState() => _AvatarGridItemState();
}

class _AvatarGridItemState extends State<_AvatarGridItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFFFDD000)
                : _isHovered
                    ? const Color(0xFFFDD000).withValues(alpha: 0.5)
                    : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: widget.isSelected
                    ? const Color(0xFFFDD000)
                    : Colors.transparent,
                width: 3),
            boxShadow: [
              BoxShadow(
                  color: Colors.black
                      .withValues(alpha: _isHovered ? 0.1 : 0.05),
                  blurRadius: _isHovered ? 6 : 4,
                  offset: const Offset(0, 2)),
            ],
          ),
          // CHANGE: bigger icon and text in avatar grid
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(widget.avatarPath,
                  width: 46, height: 46, fit: BoxFit.contain),
              const SizedBox(height: 4),
              Text(
                widget.avatarName,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width < 600 ? 7.5 : 10,
                    fontWeight: FontWeight.w500),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectionGridItem extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectionGridItem(
      {required this.label,
      required this.isSelected,
      required this.onTap});

  @override
  State<_SelectionGridItem> createState() => _SelectionGridItemState();
}

class _SelectionGridItemState extends State<_SelectionGridItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFFFDD000)
                : _isHovered
                    ? const Color(0xFFFDD000).withValues(alpha: 0.5)
                    : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: widget.isSelected
                    ? const Color(0xFFFDD000)
                    : Colors.transparent,
                width: 3),
            boxShadow: [
              BoxShadow(
                  color: Colors.black
                      .withValues(alpha: _isHovered ? 0.1 : 0.05),
                  blurRadius: _isHovered ? 6 : 4,
                  offset: const Offset(0, 2)),
            ],
          ),
          child: Center(
            child: Text(widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );
  }
}

// CHANGE: New taller variant for the Sex picker items
class _SelectionGridItemTall extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectionGridItemTall(
      {required this.label,
      required this.isSelected,
      required this.onTap});

  @override
  State<_SelectionGridItemTall> createState() =>
      _SelectionGridItemTallState();
}

class _SelectionGridItemTallState extends State<_SelectionGridItemTall> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          // CHANGE: taller padding for sex picker
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? const Color(0xFFFDD000)
                : _isHovered
                    ? const Color(0xFFFDD000).withValues(alpha: 0.5)
                    : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: widget.isSelected
                    ? const Color(0xFFFDD000)
                    : Colors.transparent,
                width: 3),
            boxShadow: [
              BoxShadow(
                  color: Colors.black
                      .withValues(alpha: _isHovered ? 0.1 : 0.05),
                  blurRadius: _isHovered ? 6 : 4,
                  offset: const Offset(0, 2)),
            ],
          ),
          child: Center(
            child: Text(widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );
  }
}