import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/container_model.dart';

class SliderSection extends StatelessWidget {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ContainerModel>(context);

    return Column(
      children: [
        _buildSlider(
          label: 'Width',
          value: model.width,
          onChanged: model.setWidth,
          max: 300,
        ),
        _buildSlider(
          label: 'Height',
          value: model.height,
          onChanged: model.setHeight,
          max: 300,
        ),
        _buildSlider(
          label: 'Radius',
          value: model.radius,
          onChanged: model.setRadius,
          max: 150,
        ),
      ],
    );
  }

  Widget _buildSlider({
    required String label,
    required double value,
    required Function(double) onChanged,
    required double max,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ${value.toStringAsFixed(2)}'),
        Slider(
          value: value,
          min: 0,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
