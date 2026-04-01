import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/portfolio_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortfolioRoot());
}

/// Root widget for dependency injection
class PortfolioRoot extends StatelessWidget {
  const PortfolioRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PortfolioProvider>(
          create: (_) => PortfolioProvider(),
        ),
      ],
      child: const PortfolioApp(),
    );
  }
}