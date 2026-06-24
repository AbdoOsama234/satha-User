import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class CustomTxtfield extends StatefulWidget {

  const CustomTxtfield({super.key, required this.hint, required this.isPassword, required this.controller});


  final String hint;
  final bool isPassword;
  final TextEditingController controller;

  @override
  State<CustomTxtfield> createState() => _CustomTxtfieldState();
}

class _CustomTxtfieldState extends State<CustomTxtfield> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText =widget.isPassword;
    super.initState();
  }

  void _togglePassword(){

    setState(() {
      _obscureText= !_obscureText;




    });

  }

  @override
  Widget build(BuildContext context) {
    return  TextFormField(



      controller: widget.controller,
      cursorColor: AppColors.primary,
      cursorHeight: 20,
      validator: (v) {

        if(v==null || v.isEmpty){

          return 'please fill ${widget.hint}';
        }else{
           return null;
        }
      },
      obscureText: _obscureText,
      decoration:InputDecoration(

        suffixIcon:
        widget.isPassword ? GestureDetector(
            onTap:
              _togglePassword,

            child: Icon(
              _obscureText?
                CupertinoIcons.eye:CupertinoIcons.eye_slash,
              color: AppColors.primary,

            )):null,

          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),

          ),

          enabledBorder: OutlineInputBorder(

              borderSide: BorderSide(color: Colors.white)
          ),
          focusedBorder:OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),

              borderSide: BorderSide(color: Colors.white)

          ),
          fillColor: Colors.white,
          hintText:widget.hint ,
           filled: true
      ) ,
    );
  }
}
