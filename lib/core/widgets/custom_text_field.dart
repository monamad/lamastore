import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final bool readOnly;
  final int? maxLines;
  final Color? fillColor;
  final Color? iconColor;
  final Color? hintTextColor;
  final Color? textColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;

  const CustomTextField({
    super.key,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.isPassword = false,
    this.obscureText = false,
    this.onTap,
    this.onChanged,
    this.readOnly = false,
    this.maxLines = 1,
    this.fillColor,
    this.iconColor,
    this.hintTextColor,
    this.textColor,
    this.borderRadius,
    this.contentPadding,
    this.textStyle,
    this.hintStyle,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isObscured = true;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _isObscured = widget.isPassword;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          Text(
            widget.labelText!,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: widget.textColor ?? theme.textTheme.bodyMedium?.color,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            color: widget.fillColor ?? theme.cardColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            validator: widget.validator,
            keyboardType: widget.keyboardType,
            obscureText: widget.isPassword ? _isObscured : widget.obscureText,
            onTap: widget.onTap,
            onChanged: widget.onChanged,
            readOnly: widget.readOnly,
            maxLines: widget.maxLines,

            style:
                widget.textStyle ??
                TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: widget.textColor ?? theme.textTheme.bodyMedium?.color,
                ),
            decoration: InputDecoration(
              fillColor: Color(0xfffbfbfd),
              hintText: widget.hintText,
              hintStyle:
                  widget.hintStyle ??
                  TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color:
                        widget.hintTextColor ??
                        theme.textTheme.bodyMedium?.color?.withValues(
                          alpha: 0.6,
                        ),
                  ),
              prefixIcon: widget.prefixIcon != null
                  ? Container(
                      margin: const EdgeInsets.only(left: 16, right: 12),
                      child: Icon(
                        widget.prefixIcon,
                        color: widget.iconColor ?? theme.iconTheme.color
                          ?..withValues(alpha: 0.7),
                        size: 22,
                      ),
                    )
                  : null,
              prefixIconConstraints: widget.prefixIcon != null
                  ? const BoxConstraints(minWidth: 50, minHeight: 22)
                  : null,
              suffixIcon: widget.isPassword
                  ? Container(
                      margin: const EdgeInsets.only(right: 16, left: 12),
                      child: GestureDetector(
                        onTap: _togglePasswordVisibility,
                        child: Icon(
                          _isObscured ? Icons.visibility_off : Icons.visibility,
                          color:
                              widget.iconColor ??
                              theme.iconTheme.color?.withValues(alpha: 0.7),
                          size: 22,
                        ),
                      ),
                    )
                  : null,
              suffixIconConstraints: widget.isPassword
                  ? const BoxConstraints(minWidth: 50, minHeight: 22)
                  : null,
              contentPadding:
                  widget.contentPadding ??
                  EdgeInsets.symmetric(
                    horizontal: widget.prefixIcon != null ? 0 : 16,
                    vertical: 16,
                  ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              filled: true,
            ),
          ),
        ),
      ],
    );
  }
}

class Validators {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? defaultPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? defaultConfirmPasswordValidator(
    String? value,
    String? passwordToMatch,
  ) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordToMatch) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? defaultNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? defaultPhoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length < 10) {
      return 'Please enter a valid phone number';
    }
    return null;
  }
}
