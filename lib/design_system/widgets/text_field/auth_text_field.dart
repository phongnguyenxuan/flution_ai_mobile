import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthTextField extends FormField<String> {
  final TextEditingController? textEditingController;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  AuthTextField({
    super.key,
    super.initialValue,
    super.onSaved,
    super.validator,
    String? labelText,
    String? hint,
    Widget? suffix,
    Widget? typingSuffix,
    Widget? prefix,
    bool enabled = true,
    bool readOnly = false,
    bool isPassword = false,
    bool alwaysValidate = false,
    bool myAutoValidate = false,
    TextInputType? inputType,
    List<TextInputFormatter>? inputFormatters,
    int? maxLength,
    int? maxLines,
    int? minLines,
    bool? autoFocus,
    TextInputAction? textInputAction,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    this.textEditingController,
    this.focusNode,
    this.nextFocusNode,
  }) : super(
         autovalidateMode:
             alwaysValidate
                 ? AutovalidateMode.always
                 : myAutoValidate
                 ? AutovalidateMode.onUserInteraction
                 : AutovalidateMode.disabled,
         builder: (FormFieldState<String> field) {
           final state = field as AuthTextFieldState;

           Widget? suffixIconWidget;
           if (isPassword) {
             suffixIconWidget = IconButton(
               icon: Icon(
                 state.obscureText
                     ? Icons.visibility_off_outlined
                     : Icons.visibility_outlined,
                 size: 20,
                 color: Theme.of(field.context).colorScheme.onSurfaceVariant,
               ),
               onPressed: () => state.togglePasswordVisibility(),
             );
           } else if (state.value != null && state.value!.isNotEmpty) {
             suffixIconWidget = typingSuffix ?? suffix;
           } else {
             suffixIconWidget = suffix;
           }

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               if (labelText != null)
                 Padding(
                   padding: const EdgeInsets.only(bottom: 8),
                   child: Text(
                     labelText,
                     style: Theme.of(field.context).textTheme.titleMedium
                         ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                   ),
                 ),
               CompositedTransformTarget(
                 link: state._layerLink,
                 child: TextField(
                   readOnly: readOnly,
                   minLines: minLines ?? 1,
                   maxLines: maxLines ?? 1,
                   autofocus: autoFocus ?? false,
                   focusNode: focusNode,
                   cursorColor: Theme.of(field.context).colorScheme.primary,
                   controller: state.textEditingController,
                   keyboardType: inputType,
                   inputFormatters: inputFormatters,
                   maxLength: maxLength,
                   textInputAction:
                       textInputAction ??
                       (nextFocusNode != null
                           ? TextInputAction.next
                           : TextInputAction.done),
                   obscureText: isPassword ? state.obscureText : false,
                   onChanged: (text) {
                     state.didChange(text);
                     if (onChanged != null) onChanged(text);
                   },
                   onSubmitted: (text) {
                     if (nextFocusNode != null) {
                       nextFocusNode.requestFocus();
                     } else {
                       focusNode?.unfocus();
                     }
                     if (onSubmitted != null) onSubmitted(text);
                   },
                   decoration: const InputDecoration()
                       .applyDefaults(
                         Theme.of(field.context).inputDecorationTheme,
                       )
                       .copyWith(
                         fillColor:
                             readOnly
                                 ? Theme.of(
                                   field.context,
                                 ).colorScheme.surfaceContainerHighest
                                 : null,
                         hintText: hint,
                         isDense: true,
                         hintStyle: Theme.of(
                           field.context,
                         ).textTheme.bodyMedium?.copyWith(
                           fontSize: 16,
                           fontWeight: FontWeight.w400,
                           color: Theme.of(field.context)
                               .colorScheme
                               .onSurfaceVariant
                               .withValues(alpha: 0.6),
                         ),
                         suffixIcon: suffixIconWidget,
                         // Error is shown via overlay tooltip, not inline
                         errorText: null,
                         enabled: enabled,
                         counter: const SizedBox.shrink(),
                         prefixIcon: prefix,
                       ),
                 ),
               ),
             ],
           );
         },
       );

  @override
  AuthTextFieldState createState() => AuthTextFieldState();
}

class AuthTextFieldState extends FormFieldState<String> {
  late TextEditingController textEditingController;
  bool obscureText = true;

  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _tooltipEntry;
  String? _shownError;

  @override
  AuthTextField get widget => super.widget as AuthTextField;

  @override
  void initState() {
    super.initState();
    textEditingController =
        widget.textEditingController ??
        TextEditingController(text: widget.initialValue);
  }

  // Every state update re-syncs the tooltip after the frame is drawn.
  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncTooltip();
    });
  }

  void _syncTooltip() {
    final err = errorText;
    if (err != null && err != _shownError) {
      _shownError = err;
      _showTooltip(err);
    } else if (err == null && _shownError != null) {
      _shownError = null;
      _hideTooltip();
    }
  }

  void _showTooltip(String message) {
    _hideTooltip();
    _tooltipEntry = OverlayEntry(
      builder:
          (_) => _ValidationTooltip(layerLink: _layerLink, message: message),
    );
    Overlay.of(context).insert(_tooltipEntry!);
  }

  void _hideTooltip() {
    _tooltipEntry?.remove();
    _tooltipEntry = null;
  }

  void hideValidationTooltip() {
    _shownError = null;
    _hideTooltip();
  }

  @override
  void deactivate() {
    _hideTooltip();
    super.deactivate();
  }

  @override
  void dispose() {
    _hideTooltip();
    if (widget.textEditingController == null) {
      textEditingController.dispose();
    }
    super.dispose();
  }

  void togglePasswordVisibility() {
    setState(() {
      obscureText = !obscureText;
    });
  }
}

// ---------------------------------------------------------------------------
// Overlay tooltip widget
// ---------------------------------------------------------------------------

class _ValidationTooltip extends StatelessWidget {
  final LayerLink layerLink;
  final String message;

  const _ValidationTooltip({required this.layerLink, required this.message});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      top: 0,
      child: CompositedTransformFollower(
        link: layerLink,
        showWhenUnlinked: false,
        targetAnchor: Alignment.bottomLeft,
        followerAnchor: Alignment.topLeft,
        offset: const Offset(0, 4),
        child: Material(
          color: Colors.transparent,
          child: IgnorePointer(
            child: CustomPaint(
              painter: const _TooltipShapePainter(),
              child: Padding(
                // top = arrowHeight(8) + inner padding(8) = 16
                padding: const EdgeInsets.fromLTRB(10, 16, 10, 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.warning_rounded,
                      color: Color(0xFFF59E0B),
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 180),
                      child: Text(
                        message,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF1A1A1A),
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.none,
                        ),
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

// ---------------------------------------------------------------------------
// Custom painter for the tooltip bubble shape (body + upward arrow)
// ---------------------------------------------------------------------------

class _TooltipShapePainter extends CustomPainter {
  const _TooltipShapePainter();

  // Arrow dimensions & position
  static const double _ax = 16.0; // arrow left foot x
  static const double _aw = 14.0; // arrow base width
  static const double _ah = 8.0; // arrow height
  static const double _r = 6.0; // corner radius

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Build tooltip shape: rounded rect with upward arrow notch at top-left
    final path =
        Path()
          ..moveTo(_ax + _aw / 2, 0) // arrow tip (top)
          ..lineTo(_ax + _aw, _ah) // arrow right foot
          ..lineTo(w - _r, _ah)
          ..arcToPoint(Offset(w, _ah + _r), radius: const Radius.circular(_r))
          ..lineTo(w, h - _r)
          ..arcToPoint(Offset(w - _r, h), radius: const Radius.circular(_r))
          ..lineTo(_r, h)
          ..arcToPoint(Offset(0, h - _r), radius: const Radius.circular(_r))
          ..lineTo(0, _ah + _r)
          ..arcToPoint(Offset(_r, _ah), radius: const Radius.circular(_r))
          ..lineTo(_ax, _ah) // arrow left foot
          ..close();

    // Shadow
    canvas.drawShadow(path, Colors.black26, 6, false);

    // White fill
    canvas.drawPath(path, Paint()..color = Colors.white);

    // Border
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFE0E0E0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(_TooltipShapePainter old) => false;
}
