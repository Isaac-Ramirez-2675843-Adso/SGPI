import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _Carro = 'Carro';
  String get Carro => _Carro;
  set Carro(String value) {
    _Carro = value;
  }

  String _Moto = 'Moto';
  String get Moto => _Moto;
  set Moto(String value) {
    _Moto = value;
  }

  List<dynamic> _listaArqueo = [];
  List<dynamic> get listaArqueo => _listaArqueo;
  set listaArqueo(List<dynamic> value) {
    _listaArqueo = value;
  }

  void addToListaArqueo(dynamic value) {
    listaArqueo.add(value);
  }

  void removeFromListaArqueo(dynamic value) {
    listaArqueo.remove(value);
  }

  void removeAtIndexFromListaArqueo(int index) {
    listaArqueo.removeAt(index);
  }

  void updateListaArqueoAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    listaArqueo[index] = updateFn(_listaArqueo[index]);
  }

  void insertAtIndexInListaArqueo(int index, dynamic value) {
    listaArqueo.insert(index, value);
  }

  int _fraccion = 0;
  int get fraccion => _fraccion;
  set fraccion(int value) {
    _fraccion = value;
  }

  int _horaCarro = 0;
  int get horaCarro => _horaCarro;
  set horaCarro(int value) {
    _horaCarro = value;
  }

  int _horaMoto = 0;
  int get horaMoto => _horaMoto;
  set horaMoto(int value) {
    _horaMoto = value;
  }

  String _tipoVehiculo = '';
  String get tipoVehiculo => _tipoVehiculo;
  set tipoVehiculo(String value) {
    _tipoVehiculo = value;
  }

  String _horaSalida = '';
  String get horaSalida => _horaSalida;
  set horaSalida(String value) {
    _horaSalida = value;
  }

  String _horaEntrada = '';
  String get horaEntrada => _horaEntrada;
  set horaEntrada(String value) {
    _horaEntrada = value;
  }

  String _tiempoParqueo = '';
  String get tiempoParqueo => _tiempoParqueo;
  set tiempoParqueo(String value) {
    _tiempoParqueo = value;
  }

  double _iva = 0.0;
  double get iva => _iva;
  set iva(double value) {
    _iva = value;
  }

  double _subTotal = 0.0;
  double get subTotal => _subTotal;
  set subTotal(double value) {
    _subTotal = value;
  }

  double _total = 0.0;
  double get total => _total;
  set total(double value) {
    _total = value;
  }

  bool _botonImprimirVisible = false;
  bool get botonImprimirVisible => _botonImprimirVisible;
  set botonImprimirVisible(bool value) {
    _botonImprimirVisible = value;
  }

  bool _enabledBuscar = true;
  bool get enabledBuscar => _enabledBuscar;
  set enabledBuscar(bool value) {
    _enabledBuscar = value;
  }
}
