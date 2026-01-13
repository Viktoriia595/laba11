import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/container_model.dart';

class ContainerDisplay extends StatelessWidget {
  const ContainerDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ContainerModel>(context);

    return Container(
      width: model.width,
      height: model.height,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(model.radius),
        ),
      ),
    );
  }
}
