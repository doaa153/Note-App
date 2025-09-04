import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final int maxLines;
  final FormFieldSetter<String>? onSaved;
  String initialText;
  bool expands;
  CustomTextField({super.key, this.hintText,  this.maxLines=1, this.onSaved, this.initialText = '', this.expands = false});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.initialText,
      onSaved: widget.onSaved, 
      expands: widget.expands,
      maxLines: widget.maxLines, 
      validator: (value) {
        if(value == null || value.trim().isEmpty){
          return 'This field is required';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: widget.hintText,
        border: myBorder(),
        enabledBorder: myBorder(),
        focusedBorder:  myBorder(),
        
      ),
    );
  }
}
OutlineInputBorder myBorder(){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide(color: Colors.grey.shade400)
      
    );
  }