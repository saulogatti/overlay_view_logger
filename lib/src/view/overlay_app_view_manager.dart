import 'package:material_ui/material_ui.dart';

import 'package:overlay_view_logger/src/view/overlay_app_view.dart';

/// Controla a exibição do painel de registros sobre a rota atual.
class OverlayAppViewManager {
  static final _routes = <RawDialogRoute<void>>[];

  static OverlayEntry? get overlayEntry =>
      _routes.lastOrNull?.overlayEntries.lastOrNull;

  static void removeOverlayAppView() {
    final RawDialogRoute<void>? route = _routes.lastOrNull;
    if (route == null || !route.isActive) return;
    final NavigatorState navigator = route.navigator!;
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  static void showOverlayAppView(
    BuildContext context,
    double width,
    double height,
  ) {
    if (width <= 0 || height <= 0) {
      throw ArgumentError('Width and height must be greater than 0');
    }

    if (_routes.lastOrNull?.isCurrent ?? false) removeOverlayAppView();
    final route = RawDialogRoute<void>(
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      pageBuilder: (context, animation, secondaryAnimation) =>
          _LogPanel(width: width, height: height),
    );
    _routes.add(route);
    Navigator.of(context, rootNavigator: true).push(route).whenComplete(() {
      _routes.remove(route);
    });
  }
}

class _LogPanel extends StatefulWidget {
  const _LogPanel({required this.width, required this.height});

  final double width;
  final double height;

  @override
  State<_LogPanel> createState() => _LogPanelState();
}

class _LogPanelState extends State<_LogPanel> {
  Offset? _position;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double width = widget.width.clamp(0.0, constraints.maxWidth);
          final double height = widget.height.clamp(0.0, constraints.maxHeight);
          final double maxX = constraints.maxWidth - width;
          final double maxY = constraints.maxHeight - height;
          final double left = (_position?.dx ?? 0).clamp(0.0, maxX);
          final double top = (_position?.dy ?? maxY / 2).clamp(0.0, maxY);
          return Stack(
            children: [
              Positioned(
                left: left,
                top: top,
                width: width,
                height: height,
                child: Material(
                  elevation: 8,
                  child: Column(
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onPanUpdate: (details) => setState(() {
                          _position = Offset(
                            (left + details.delta.dx).clamp(0.0, maxX),
                            (top + details.delta.dy).clamp(0.0, maxY),
                          );
                        }),
                        child: Row(
                          children: [
                            const SizedBox(width: 16),
                            const Expanded(child: Text('Log')),
                            IconButton(
                              tooltip: 'Fechar log',
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.close),
                            ),
                          ],
                        ),
                      ),
                      const Expanded(child: OverlayAppView()),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Use a mesma instância em MaterialApp.navigatorObservers e como MaterialApp.builder (build).
class LogOverlayNavigation extends NavigatorObserver {
  final _showButton = ValueNotifier(true);

  Widget build(BuildContext context, Widget? child) => Stack(
    children: [
      child!,
      Positioned(
        right: 16,
        bottom: 16,
        child: SafeArea(
          child: ValueListenableBuilder<bool>(
            valueListenable: _showButton,
            builder: (context, visible, child) =>
                visible ? child! : const SizedBox.shrink(),
            child: Semantics(
              label: 'Abrir log',
              child: FloatingActionButton.small(
                heroTag: null,
                onPressed: () {
                  final Size size = MediaQuery.sizeOf(context);
                  OverlayAppViewManager.showOverlayAppView(
                    navigator!.overlay!.context,
                    size.width,
                    size.height / 2,
                  );
                },
                child: const Icon(Icons.list_alt),
              ),
            ),
          ),
        ),
      ),
    ],
  );

  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (topRoute.isCurrent) {
        _showButton.value = !OverlayAppViewManager._routes.contains(topRoute);
      }
    });
  }
}
