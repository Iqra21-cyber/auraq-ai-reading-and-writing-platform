
import 'package:auraq_publications/presentation/views/video_player/video_player_multiple.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class Example extends StatelessWidget {
  const Example({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Example"),
      centerTitle: true,),
      body: Column(
        children: [
          Consumer<ProviderExample>(builder: (context, value, child) {
            return Slider(value: value.value, onChanged: (val) {
              value.setValue(val);
            });
          }),
          Consumer<ProviderExample>(builder: (context, value, child) {
            return Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.red.withOpacity(value.value),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.green.withOpacity(value.value),
                  ),
                )
              ],
            );
          })
        ],
      ),
    );
  }
}
