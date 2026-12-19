import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  late final TextEditingController _inputController;

  @override
  void initState() {
    super.initState();
    final initialRadius =
    context.read<ContainerDimensionController>().radius.toInt();
    _inputController = TextEditingController(text: '$initialRadius');
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _handleUpdate() {
    context
        .read<ContainerDimensionController>()
        .updateRadius(_inputController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1 - Khởi đầu & Provider')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                        color: Colors.blueAccent,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'r=${controller.radius.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _inputController,
              keyboardType: TextInputType.number,
              inputFormatters: ContainerDimensionController.digitOnlyFormatters,
              decoration: const InputDecoration(
                labelText: 'Nhập bán kính mới (10 - 200)',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _handleUpdate(),
            ),
            Consumer<ContainerDimensionController>(
              builder: (context, controller, _) {
                if (controller.errorMessage == null) {
                  return const SizedBox(height: 12);
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 12),
                  child: Text(
                    controller.errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
            ElevatedButton(
              onPressed: _handleUpdate,
              child: const Text('Cập nhật'),
            ),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () => Navigator.pushNamed(context, '/second'),
              child: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}