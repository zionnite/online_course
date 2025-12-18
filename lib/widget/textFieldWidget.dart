import 'package:currency_symbols/currency_symbols.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:online_course/utils/custom_colors.dart';

class TextFiledWidget extends StatefulWidget {
  TextFiledWidget({
    super.key,
    required this.controller,
    required this.prefixIcon,
    required this.hintText,
    this.onChange,
    required this.formName,
    this.suffixIcon,
    this.showSuffixIcon = false,
    this.isPass = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.charLimiter = false,
    this.limiterNum = 25,
    this.isMoney = false,
  });
  final TextEditingController controller;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String hintText;
  final ValueChanged<String>? onChange;
  final String formName;
  final bool showSuffixIcon;
  final bool isPass;
  final bool readOnly;
  final bool enabled;
  final int maxLines;
  final bool charLimiter;
  final int limiterNum;
  final bool isMoney;

  @override
  State<TextFiledWidget> createState() => _TextFiledWidgetState();
}

class _TextFiledWidgetState extends State<TextFiledWidget> {
  bool _passwordVisible = false;
  @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      _passwordVisible = false;
    });
  }

  final String NGN = cSymbol("NGN");

  @override
  Widget build(BuildContext context) {
    if (widget.showSuffixIcon) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          (widget.formName != 'null')
              ? Text(
                  widget.formName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: colorBlack,
                  ),
                )
              : Container(),
          const SizedBox(height: 10),
          TextFormField(
            controller: widget.controller,
            obscureText: !_passwordVisible,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            keyboardType: (widget.isMoney)
                ? TextInputType.number
                : TextInputType.text,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8.0),
              ),
              hintText: widget.hintText,
              prefixIcon: Icon(widget.prefixIcon),
              //suffixIcon: Icon(widget.suffixIcon),
              suffixIcon: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: Container(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: (_passwordVisible)
                      ? const Icon(Icons.visibility)
                      : const Icon(Icons.visibility_off),
                ),
                onTap: () {
                  /// change the visibility on click event
                  setState(() {
                    _passwordVisible = !_passwordVisible;
                  });
                },
              ),
            ),
            inputFormatters: [
              (widget.charLimiter)
                  ? LengthLimitingTextInputFormatter(widget.limiterNum)
                  : LengthLimitingTextInputFormatter(null),
            ],
            onChanged: widget.onChange,
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          (widget.formName != 'null')
              ? Text(
                  widget.formName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: colorBlack,
                  ),
                )
              : Container(),
          const SizedBox(height: 10),
          TextFormField(
            controller: widget.controller,
            obscureText: widget.isPass,
            maxLines: widget.maxLines,
            keyboardType: (widget.isMoney)
                ? TextInputType.number
                : TextInputType.text,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade600, width: 0.5),
                borderRadius: BorderRadius.circular(8.0),
              ),
              hintText: widget.hintText,
              prefixIcon: (!widget.isMoney)
                  ? Icon(widget.prefixIcon)
                  : Padding(
                      padding: const EdgeInsets.only(top: 15, left: 18.0),
                      child: Text(
                        NGN,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                        ),
                      ),
                    ),
            ),
            inputFormatters: [
              (widget.charLimiter)
                  ? LengthLimitingTextInputFormatter(widget.limiterNum)
                  : LengthLimitingTextInputFormatter(null),
            ],
            onChanged: widget.onChange,
          ),
        ],
      );
    }
  }
}
