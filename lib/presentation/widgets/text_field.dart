import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ═══════════════════════════════════════════════════════════════
// MyTextField
// ═══════════════════════════════════════════════════════════════

enum MyTextFieldVariant {
  plain,
  email,
  dropdown,
  withIcon,
  iconDropdown,
  textarea,
  labeled,
  phone,
  password,
}

class MyTextField<T> extends StatefulWidget {
  final MyTextFieldVariant variant;
  final String hint;
  final String? label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final TextInputAction? textInputAction;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final String? Function(T?)? dropdownValidator;
  final AutovalidateMode autovalidateMode;
  final String? inputFilterPattern;
  final bool obscureText;
  final T? dropdownValue;
  final void Function(T?)? onDropdownChanged;
  final bool searchable;
  final bool enabled;
  final TextInputType? keyboardType;
  final int? maxLength;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;

  const MyTextField({
    super.key,
    this.variant = MyTextFieldVariant.plain,
    this.hint = '',
    this.label,
    this.controller,
    this.focusNode,
    this.nextFocusNode,
    this.textInputAction,
    this.prefixIcon,
    this.validator,
    this.dropdownValidator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.inputFilterPattern,
    this.obscureText = false,
    this.dropdownValue,
    this.onDropdownChanged,
    this.searchable = false,
    this.enabled = true,
    this.keyboardType,
    this.maxLength=50,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  State<MyTextField<T>> createState() => _MyTextFieldState<T>();
}

class _MyTextFieldState<T> extends State<MyTextField<T>> {
  late final FocusNode _focus;
  bool _isFocused = false;
  bool _obscured = true;

  @override
  void initState() {
    super.initState();
    _focus = widget.focusNode ?? FocusNode();
    _focus.addListener(() {
      if (mounted) setState(() => _isFocused = _focus.hasFocus);
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  bool get _isPassword    => widget.variant == MyTextFieldVariant.password;
  bool get _isEmail       => widget.variant == MyTextFieldVariant.email;
  bool get _isPhone       => widget.variant == MyTextFieldVariant.phone;
  bool get _isTextarea    => widget.variant == MyTextFieldVariant.textarea;
  // label koi bhi variant pe dikhega agar label param pass kiya ho
  bool get _isLabeled => widget.label != null;
  bool get _isDropdownVariant =>
      widget.variant == MyTextFieldVariant.dropdown ||
          widget.variant == MyTextFieldVariant.iconDropdown ||
          _isPhone;
   bool get _hasPrefix =>
      widget.prefixIcon != null ||
          widget.variant == MyTextFieldVariant.withIcon ||
          widget.variant == MyTextFieldVariant.iconDropdown;

  @override
  Widget build(BuildContext context) {

    Widget field = _buildMyTextField(context);

    if (_isLabeled) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      field = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              widget.label!,
            ),
          ),
          field,
        ],
      );
    }

    return field;
  }

  Widget _buildMyTextField(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // final fillColor = !widget.enabled
    //     ? (isDark ? Colors.darkBgTertiary : Colors.lightBgTertiary)
    //     : (isDark ? Colors.darkBgSecondary : Colors.lightBgSecondary);
    //
    // final borderColor = _isFocused
    //     ? Colors.darkBorderStrong
    //     : (isDark ? Colors.darkBorder : Colors.lightBorder);

    final borderWidth = _isFocused ? 1.5 : 1.0;
    // final iconColor =
    // isDark ? Colors.darkTextTertiary : Colors.lightTextTertiary;

    OutlineInputBorder makeBorder(Color color, double width) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: color, width: width),
        );

    // final normalBorder = makeBorder(borderColor, borderWidth);
    // final errorBorder  = makeBorder(Colors.red, 1.5);

    // Suffix
    Widget? suffix;
    if (_isPassword) {
      suffix = GestureDetector(
        onTap: () => setState(() => _obscured = !_obscured),
        child: Padding(
          padding: const EdgeInsets.only(right: 14),
          child: Icon(
            _obscured
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            size: 22,
            // color: iconColor,
          ),
        ),
      );
    }

    // Prefix
    Widget? prefix;
    if (_hasPrefix) {
      prefix = Padding(
        padding: const EdgeInsets.only(left: 14, right: 8),
        child: widget.prefixIcon ??
            Icon(
              Icons.person_outline_rounded,
              size: 22,
              // color: isDark
              //     ? Colors.darkTextSecondary
              //     : Colors.lightTextSecondary,
            ),
      );
    }

    final formatters = <TextInputFormatter>[
      if (widget.maxLength != null)
        LengthLimitingTextInputFormatter(widget.maxLength),
      if (widget.inputFilterPattern != null)
        FilteringTextInputFormatter.allow(RegExp(widget.inputFilterPattern!)),
    ];

    final action = widget.textInputAction ??
        (widget.nextFocusNode != null
            ? TextInputAction.next
            : _isTextarea
            ? TextInputAction.newline
            : TextInputAction.done);

    final decoration = InputDecoration(
      hintText: widget.hint,
      // hintStyle: Typography.bodyMedium(color: iconColor),
      prefixIcon: prefix,
      prefixIconConstraints:
      _hasPrefix ? const BoxConstraints(minWidth: 0, minHeight: 0) : null,
      suffixIcon: suffix,
      suffixIconConstraints:
      suffix != null ? const BoxConstraints(minWidth: 0, minHeight: 0) : null,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      // border:             normalBorder,
      // enabledBorder:      normalBorder,
      // focusedBorder:      normalBorder,
      // errorBorder:        errorBorder,
      // focusedErrorBorder: errorBorder,
      filled:    true,
      // fillColor: fillColor,
      // errorStyle: Typography.caption(color: Colors.red),
    );

    return SizedBox(
      height: _isTextarea ? 120 : null,
      child: TextFormField(
        focusNode: _focus,
        controller: widget.controller,
        enabled: widget.enabled,
        maxLines: _isPassword ? 1 : (_isTextarea ? null : 1),
        expands: _isTextarea,
        textAlignVertical:
        _isTextarea ? TextAlignVertical.top : TextAlignVertical.center,
        keyboardType: widget.keyboardType ??
            (_isPhone
                ? TextInputType.phone
                : _isEmail
                ? TextInputType.emailAddress
                : null),
        autocorrect: !_isEmail,
        enableSuggestions: !_isEmail,
        obscureText: _isPassword ? _obscured : widget.obscureText,
        textInputAction: action,
        inputFormatters: formatters.isEmpty ? null : formatters,
        // style: Typography.bodyMedium(
        //   color: isDark ? Colors.darkTextPrimary : Colors.lightTextPrimary,
        // ),
        decoration: decoration,
        validator: widget.validator,
        autovalidateMode: widget.autovalidateMode,
        onChanged: widget.onChanged,
        onFieldSubmitted: (v) {
          widget.onSubmitted?.call(v);
          if (widget.nextFocusNode != null) {
            FocusScope.of(context).requestFocus(widget.nextFocusNode);
          }
        },
      ),
    );
  }
}