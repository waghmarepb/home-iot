import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../models/device_model.dart';

class DeviceController extends GetxController {
  // Observable list of devices
  final RxList<DeviceModel> devices = <DeviceModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadDummyDevices();
  }
  
  void _loadDummyDevices() {
    devices.value = [
      DeviceModel(
        id: '1',
        name: 'Living Room Light',
        room: 'Living Room',
        type: DeviceType.light,
        icon: Iconsax.lamp_on,
        status: DeviceStatus.off,
      ),
      DeviceModel(
        id: '2',
        name: 'Bedroom Fan',
        room: 'Bedroom',
        type: DeviceType.fan,
        icon: Iconsax.wind_2,
        status: DeviceStatus.off,
        value: 0,
      ),
      DeviceModel(
        id: '3',
        name: 'Kitchen Light',
        room: 'Kitchen',
        type: DeviceType.light,
        icon: Iconsax.lamp_charge,
        status: DeviceStatus.off,
      ),
      DeviceModel(
        id: '4',
        name: 'Ceiling Fan',
        room: 'Living Room',
        type: DeviceType.fan,
        icon: Iconsax.wind,
        status: DeviceStatus.off,
        value: 0,
      ),
      DeviceModel(
        id: '5',
        name: 'Balcony Light',
        room: 'Balcony',
        type: DeviceType.light,
        icon: Iconsax.lamp_1,
        status: DeviceStatus.off,
      ),
      DeviceModel(
        id: '6',
        name: 'Table Fan',
        room: 'Bedroom',
        type: DeviceType.fan,
        icon: Iconsax.wind_2,
        status: DeviceStatus.off,
        value: 0,
      ),
    ];
  }
  
  void toggleDevice(String deviceId) {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      devices[index].toggle();
      devices.refresh();
    }
  }
  
  void turnOnDevice(String deviceId) {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      devices[index].turnOn();
      devices.refresh();
    }
  }
  
  void turnOffDevice(String deviceId) {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      devices[index].turnOff();
      devices.refresh();
    }
  }
  
  void setDeviceValue(String deviceId, int value) {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      devices[index].value = value;
      devices.refresh();
    }
  }
  
  List<DeviceModel> getDevicesByType(DeviceType type) {
    return devices.where((d) => d.type == type).toList();
  }
  
  List<DeviceModel> getDevicesByRoom(String room) {
    return devices.where((d) => d.room == room).toList();
  }
  
  List<DeviceModel> getActiveDevices() {
    return devices.where((d) => d.isOn).toList();
  }
  
  int get totalDevices => devices.length;
  int get activeDevices => devices.where((d) => d.isOn).length;
  int get inactiveDevices => devices.where((d) => d.isOff).length;
}

