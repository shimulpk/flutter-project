import 'package:flutter/material.dart';

import 'router/app_router.dart';

class GmsApp extends StatelessWidget {
  const GmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Garments Management System',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}