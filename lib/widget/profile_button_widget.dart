import 'package:flutter/material.dart';

class ProfileButtonWidget extends StatefulWidget {
  const ProfileButtonWidget({
    super.key,
    required this.onTap,
    required this.icon,
    required this.title,
    this.showTrailing = true,
    this.titleColor = Colors.black87,
  });

  final VoidCallback onTap;
  final Icon icon;
  final String title;
  final bool showTrailing;
  final Color titleColor;

  @override
  State<ProfileButtonWidget> createState() => _ProfileButtonWidgetState();
}

class _ProfileButtonWidgetState extends State<ProfileButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  widget.icon,
                  const SizedBox(width: 20),
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: widget.titleColor,
                    ),
                  )
                ],
              ),
              (widget.showTrailing)
                  ? const Icon(
                      Icons.chevron_right,
                      size: 35,
                      color: Colors.black54,
                    )
                  : Container(),
            ],
          ),
        ),
      ),
    );
  }
}
