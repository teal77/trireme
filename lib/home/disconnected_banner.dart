/*
 * Trireme for Deluge - A Deluge thin client for Android.
 * Copyright (C) 2025  Aashrava Holla
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import 'package:trireme/common/common.dart';

import '../common/widgets/banner.dart';

class DisconnectedBanner extends StatefulWidget {
  const DisconnectedBanner({super.key});

  @override
  State<DisconnectedBanner> createState() => _DisconnectedBannerState();
}

class _DisconnectedBannerState extends State<DisconnectedBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late ClientProviderState clientProvider;
  ValueListenable<bool>? connectionLost;
  var enableRetry = true;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
        duration: const Duration(milliseconds: 200), vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    connectionLost?.removeListener(updateVisibility);
    clientProvider = ClientProvider.of(context);
    connectionLost = clientProvider.connectionLost;
    connectionLost!.addListener(updateVisibility);
    updateVisibility();
  }

  void updateVisibility() {
    if (connectionLost!.value) {
      controller.forward();
    } else {
      controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final animation = CurvedAnimation(parent: controller, curve: Curves.ease);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => TickerMode(
          enabled: animation.value > 0.0,
          child: ClipRect(
            child: Align(
              alignment: AlignmentDirectional.bottomEnd,
              heightFactor: animation.value,
              child: child,
            ),
          )),
      child: TriremeBanner(Strings.homeDisconnectedInfo, [
        TextButton(
          onPressed: enableRetry ? onRetryPressed : null,
          child: Text(Strings.strcRetry),
        )
      ]),
    );
  }

  @override
  void dispose() {
    connectionLost?.removeListener(updateVisibility);
    controller.dispose();
    super.dispose();
  }

  void onRetryPressed() async {
    setState(() {
      enableRetry = false;
    });
    await clientProvider.ensureConnected();
    if (!mounted) return;
    setState(() {
      enableRetry = true;
    });
  }
}
