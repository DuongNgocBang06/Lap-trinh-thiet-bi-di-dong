import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 3 - Cuối')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Consumer<ContainerDimensionController>(
                builder: (context, controller, _) {
                  return Text(
                    'Bán kính đang lưu: ${controller.radius.toStringAsFixed(0)} px',
                    style: Theme.of(context).textTheme.titleLarge,
                  );
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  } else {
                    Navigator.pushReplacementNamed(context, '/');
                  }
                },
                child: const Text('Quay về Page 1 (pop)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
