import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controller.dart';
import 'last_table.dart';
import 'main.dart';

const empty = '-';
int headerPdfColor = 0xc4c4c4;

Widget defaultEditText({
  bool table=false,
  bool readOnly=false,
  int lines = 1,
  Function()? onTap,
  TextEditingController? controller,
  String hintText='',
  textLength = -1,
  BuildContext? context ,
  String textplace='',
}){
  return Padding(
    padding: const EdgeInsets.all(5.0),
    child: Directionality(
      textDirection:  c.arabic.value?TextDirection.rtl:TextDirection.ltr,
      child: TextFormField(
        textAlign: table?TextAlign.center:TextAlign.justify,
        readOnly: readOnly,
        maxLines: lines,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return c.arabic.value?'الرجاء ادخال البيانات':'Fill The Empty Data';
          }
          if(value.length > textLength && textLength != -1){
            return 'Text cannot exceed $textLength characters';
          }
          return null;
        },
        onTap: (){
          if (context != null) {
                  lastTable(textplace,context,controller!.text).then((val){
                    controller.text=val;
                  });
          }
          onTap!();
        },
        textDirection: c.arabic.value?TextDirection.rtl:TextDirection.ltr,
        controller: controller,
        decoration: table?null:InputDecoration(
          label: Text(hintText,textDirection: c.arabic.value?TextDirection.rtl:TextDirection.ltr,),
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(15.0),
          ),
          suffixIcon: IconButton(
            onPressed: () {
              controller?.clear();
            },
            icon: const Icon(Icons.cancel_outlined),
          ),
        ),
      ),
    ),
  );
}

Widget defaultTextHeader(String text,{Color color = Colors.red}){
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Text(text,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: color),),
  );
}

Widget dropDownList({
  required List<String> itemList,
  String hintText='',
 // TextInputType textInputType = TextInputType.text,
  required TextEditingController textController,
  double? widthSize,
  bool table= false,
  void Function()? onTap,
  void Function(String)? onChanged,
  IconData iconData = Icons.cancel_outlined,
}) {
  return SizedBox(
    width: widthSize,
    child: Autocomplete<String>(
      onSelected: (val) {
        textController.text = val;
        if (onChanged != null) {
          onChanged(val);
        }
      },
      initialValue: textController.value,
      fieldViewBuilder: (context, textController1, node, onFieldSubmitted) {
        return Directionality(
          textDirection: c.arabic.value?TextDirection.rtl:TextDirection.ltr,
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: TextFormField(
              textAlign: table?TextAlign.center:TextAlign.justify,
              onChanged: (val){
                if (onChanged != null) {
                  onChanged(val);
                }
              },
              onTap: (){
               if(onTap!=null){
                 onTap();
               }
                textController1.clear();
                textController.clear();
              },
             // readOnly: true,
              decoration: table?null:InputDecoration(
                labelText: hintText,
                suffixIcon: IconButton(
                  onPressed: () {
                    textController1.clear();
                    textController.clear();
                  },
                  icon: Icon(iconData),
                  color: Colors.black,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return c.arabic.value?'الرجاء ادخال البيانات':'Fill The Empty Data';
                }
                return null;
              },
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              controller: textController,
              focusNode: node,
              onFieldSubmitted: (text) {
                onFieldSubmitted();
              },
            ),
          ),
        );
      },
      optionsBuilder: (value) {
        if (value.text.isEmpty || itemList.isEmpty) {
          return itemList.map((item) {
            return item;
          }).toList();
        } else {
          List<String> options = [];
          for (var item in itemList) {
             if (item.contains(value.text)) {
                options.add(item);
              }
          }
          return options;
        }
      },
    ),
  );
}

