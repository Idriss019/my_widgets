import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DropDownList extends StatelessWidget {
  final List<String> filterList;
  final double heightDropContainer;
  final TextEditingController controller;
  final Function? onChangedTextField;
  final Function? onChangedDrop;
  final TextInputFormatter? formatInput;
  final Color myColor;
  final Color invertColor;
  final int countColumn;

  const DropDownList({
    super.key,
    required TextEditingController controller,
    required this.heightDropContainer,
    required this.filterList,
    required this.myColor,
    required this.invertColor,
    required this.countColumn,
    this.onChangedTextField,
    this.onChangedDrop,
    this.formatInput,
  }) : controller = controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          child: Center(
            child: TextField(
              controller: controller,
              onChanged: (value) {
                onChangedTextField?.call(value);
              },
              cursorColor: invertColor,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: invertColor, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: invertColor, width: 1.5),
                ),
              ),
              inputFormatters: formatInput != null ? [formatInput!] : null,
            ),
          ),
        ),
        SizedBox(
          height: heightDropContainer *
              (filterList.length > 3 ? countColumn : filterList.length),
          child: ListView.builder(
            itemCount: filterList.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                height: heightDropContainer,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.5),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: TextButton(
                  onPressed: () {
                    onChangedDrop?.call(filterList[index]);
                  },
                  child: Text(
                    filterList[index],
                    style: TextStyle(fontSize: 20, color: myColor),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
