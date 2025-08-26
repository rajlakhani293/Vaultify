import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MobileInput extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const MobileInput({super.key, required this.controller, this.onChanged});
  @override
  State<MobileInput> createState() => _MobileInputState();
}

class _MobileInputState extends State<MobileInput> {
  String rawMobile = "";

  String _formatNumber(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length <= 5) return digits;
    return '${digits.substring(0, 5)} ${digits.substring(5)}';
  }

  void _onChanged(String value) {
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    setState(() {
      rawMobile = digitsOnly;
    });

    final formatted = _formatNumber(digitsOnly);
    widget.onChanged?.call(formatted);

    if (formatted != widget.controller.text) {
      widget.controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Text("🇮🇳", style: TextStyle(fontSize: 21,)),
          const SizedBox(width: 10),
          const Text("+91", style: TextStyle(fontSize: 20,fontFamily: 'inter',fontWeight: FontWeight.w500)),
          const SizedBox(width: 8),
          const VerticalDivider(width: 1, thickness: 1, color: Colors.grey),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: TextInputType.number,
              inputFormatters: [LengthLimitingTextInputFormatter(11)],
              style: const TextStyle(fontSize: 20,fontFamily: 'inter',fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                counterText: "",
                hintText: "00000 00000",
                hintStyle: TextStyle(fontSize: 20,fontFamily: 'inter',fontWeight: FontWeight.w500),
                border: InputBorder.none,
              ),
              onChanged: _onChanged,
            ),
          )
        ],
      ),
    );
  }
}
