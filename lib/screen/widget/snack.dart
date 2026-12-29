import 'package:material_ui/material_ui.dart';

class Snack extends StatefulWidget {
  final String message;
  final double left;
  final double right;
  final double bottom;

  Snack({
    super.key,
    required this.message,
    required this.left,
    required this.right,
    required this.bottom,
  });

  @override
  State<Snack> createState() => _SnackState();
}

class _SnackState extends State<Snack> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.left,
      right: widget.right,
      bottom: widget.bottom,
      child: IgnorePointer(
        ignoring: true,
        child: Container(
          padding: .symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: .circular(8),
          ),
          alignment: .center,
          child: Text(
            widget.message,
            style: TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ),
    );
  }
}
