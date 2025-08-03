import 'package:flutter/material.dart';
import 'package:untitled16/model/tea_model.dart';

class TeaWidget extends StatefulWidget {
  final TeaModel teaModel;
  const TeaWidget({required this.teaModel});

  @override
  State<TeaWidget> createState() => _TeaWidgetState();
}

class _TeaWidgetState extends State<TeaWidget> {
  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 1/1,
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(widget.teaModel.imageTea),
            fit: BoxFit.cover
          )
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomRight,
              colors: [
                Colors.black.withOpacity(0.8),
                Colors.black.withOpacity(0.2),
              ]
            )
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(widget.teaModel.titleTea, style: const TextStyle(
              color: Colors.white, fontSize: 20
            ),
            ),
          ),
        ),
      ),
    );
  }
}
