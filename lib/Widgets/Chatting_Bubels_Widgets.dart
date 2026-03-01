import 'package:flutter/material.dart';

class ChattingBubelsWidgets extends StatelessWidget {
  final String message;
  final String timeMessage;
  final bool isSender; // true = user, false = other

  const ChattingBubelsWidgets({
    super.key,
    required this.message,
    required this.timeMessage,
    required this.isSender,
  });

  ///                   Should putting it   →   in a Column widget or ListView widget         for the Height take size of widget not the screen
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSender ? Alignment.centerLeft : Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.85,
          minWidth: 60,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: isSender ? Colors.indigo : Colors.blueGrey[900],
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(10),
              topRight: const Radius.circular(10),
              bottomRight: isSender ? const Radius.circular(10) : Radius.zero,
              bottomLeft: isSender ? Radius.zero : const Radius.circular(10),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // الرسالة
              Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 6),

              // الوقت + علامة القراءة
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    timeMessage,
                    style: const TextStyle(fontSize: 10, color: Colors.white70),
                  ),
                  if (isSender) ...[
                    const SizedBox(width: 5),
                    Image.asset(
                      'assets/images/double-check.png',
                      height: 14,
                      width: 14,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
