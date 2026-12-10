
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/model_class.dart';

class AccomplishmentWidget extends StatelessWidget {
  final ModelClass modelClass;

  const AccomplishmentWidget({super.key, required this.modelClass});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SelectableText(
              modelClass.image.toString(),
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.teal.shade900,
              ),
            ),
          ),
          SizedBox(height: 8,),
          SelectableText(
            modelClass.name.toString(),
            style: TextStyle(
              fontSize: 16,
                color: Colors.black87
            ),
            textAlign: TextAlign.justify,
          ),
          SizedBox(height: 17,),
          Divider(color: Colors.teal.shade400,),
        ],
      ),
    );
  }
}
