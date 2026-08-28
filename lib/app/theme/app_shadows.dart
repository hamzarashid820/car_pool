import 'package:flutter/material.dart';

class AppShadows {
  const AppShadows._();

  static final List<BoxShadow> role_selection_cardsShadows = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1), // rgba(0, 0, 0, 0.1)
      blurRadius: 38.24, // blur
      spreadRadius: 5, //
      offset: const Offset(13.08, 9.06), // x, y
    ),
  ];

  static final List<BoxShadow> chat_bubbleShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 38.24,
      spreadRadius: 0,
      offset: const Offset(13.08, 9.06),
    ),
  ];

  static final List<BoxShadow> appbarShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 38.24,
      spreadRadius: 0,
      offset: const Offset(13.08, 9.06),
    ),
  ];

  static final List<BoxShadow> available_rides_cardsShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 32.6,
      spreadRadius: 5,
      offset: const Offset(2, 2),
    ),
  ];

  static final List<BoxShadow> user_payment_card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 38.24,
      spreadRadius: 5,
      offset: const Offset(13.08, 9.06),
    ),
  ];

  static final List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 38.24,
      spreadRadius: 5,
      offset: const Offset(13.08, 9.06),
    ),
  ];
}
