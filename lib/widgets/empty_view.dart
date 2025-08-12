import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(
            'https://cdn-icons-png.flaticon.com/512/7466/7466139.png',width: 150,
          ),
          SizedBox(height: 20),
          Text('No notes found', style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
