import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 2 - Trung gian')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Consumer<ContainerDimensionController>(
                builder: (context, controller, _) {
                  final diameter = controller.radius * 2;
                  return Column(
                    children: [
                      Container(
                        width: diameter,
                        height: diameter,
                        decoration: const BoxDecoration(
                          color: Colors.teal,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${controller.radius.toStringAsFixed(0)} px',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Trạng thái đồng bộ từ Provider'),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Page3()),
                  );
                },
                child: const Text('Sang Page 3 (MaterialPageRoute)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}