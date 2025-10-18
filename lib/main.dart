import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/cars/models/car.dart';
import 'features/cars/screens/home_screen.dart';
import 'features/cars/state/car_controller.dart';
import 'shared/theme/app_theme.dart';

void main() {
  runApp(const CarCatalogApp());
}

class CarCatalogApp extends StatefulWidget {
  const CarCatalogApp({super.key});

  @override
  State<CarCatalogApp> createState() => _CarCatalogAppState();
}

class _CarCatalogAppState extends State<CarCatalogApp> {
  late final CarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CarController();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Картотека авто',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ru', 'RU'),
        Locale('en'),
      ],
      home: HomeScreen(
        cars: _controller.allCars,
        onCreateCar: _handleCreateCar,
        onUpdateCar: _handleUpdateCar,
        onDeleteCar: _handleDeleteCar,
        onToggleArchive: _handleToggleArchive,
      ),
    );
  }

  void _handleCreateCar(Car car) {
    setState(() {
      _controller.addCar(car);
    });
  }

  void _handleUpdateCar(String id, Car updatedCar) {
    setState(() {
      _controller.updateCar(id, updatedCar);
    });
  }

  void _handleDeleteCar(String id) {
    setState(() {
      _controller.removeCar(id);
    });
  }

  void _handleToggleArchive(String id) {
    setState(() {
      _controller.toggleArchive(id);
    });
  }
}
