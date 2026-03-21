import 'package:flutter/material.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String labelText;
  final String? hintText;
  final bool isPassword;
  const CustomTextField({
    super.key,
    required this.labelText,
    this.hintText = '',
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(widget.labelText, style: TextStyle(fontSize: 14)),
          TextFormField(
            obscureText: widget.isPassword && _isObscure,
            onTapUpOutside: (event) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 13,
                horizontal: 13,
              ),
              filled: true,
              hint: Text(
                widget.hintText.toString(),
                style: TextStyle(color: AppColors.grey, fontSize: 15),
              ),
              fillColor: const Color.fromARGB(255, 236, 236, 236),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(12),
              ),

              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _isObscure ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.grey,
                      ),
                      onPressed: () {
                        setState(() => _isObscure = !_isObscure);
                      },
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
