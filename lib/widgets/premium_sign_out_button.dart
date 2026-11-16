import 'package:flutter/material.dart';

/// Shared outlined capsule matching the Continue as Guest button design.
class PremiumSignOutButton extends StatelessWidget {
  const PremiumSignOutButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  static const Color _teal = Color(0xFF006367);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FractionallySizedBox(
        widthFactor: .84,
        child: SizedBox(
          height: 55,
          child: Material(
            color: Colors.transparent,
            shape: StadiumBorder(
              side: BorderSide(color: _teal.withOpacity(.7), width: 1),
            ),
            child: InkWell(
              customBorder: const StadiumBorder(),
              onTap: onPressed,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 5, 6, 5),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'SIGN OUT',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _teal,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                    Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _teal,
                        border: Border.all(color: _teal),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
