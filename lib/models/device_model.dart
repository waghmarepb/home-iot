import 'package:flutter/material.dart';

enum DeviceType { light, fan, tv, ac, other }

enum DeviceStatus { on, off, disconnected }

class DeviceModel {
  final String id;
  final String name;
  final String room;
  final DeviceType type;
  final IconData icon;
  DeviceStatus status;
  int? value; // For devices with variable control (fan speed, brightness, etc.)

  DeviceModel({
    required this.id,
    required this.name,
    required this.room,
    required this.type,
    required this.icon,
    this.status = DeviceStatus.off,
    this.value,
  });

  bool get isOn => status == DeviceStatus.on;
  bool get isOff => status == DeviceStatus.off;
  bool get isDisconnected => status == DeviceStatus.disconnected;

  void toggle() {
    if (status == DeviceStatus.on) {
      status = DeviceStatus.off;
    } else if (status == DeviceStatus.off) {
      status = DeviceStatus.on;
    }
  }

  void turnOn() {
    status = DeviceStatus.on;
  }

  void turnOff() {
    status = DeviceStatus.off;
  }

  void setDisconnected() {
    status = DeviceStatus.disconnected;
  }
}

