import 'package:flutter/material.dart';
import '../model/homeActiveStatusModel.dart';
import '../model/homeHederModel.dart';
import '../model/newOrderModel.dart';
import '../repo/homeRepo.dart';

class HomeProvider with ChangeNotifier {
  final HomeRepository _repo = HomeRepository();
  bool loading = false;
  HomeHederModel? getHomeHederData;

  Future<void> fetchHomeHederData() async {
    loading = true;
    notifyListeners();
    try {
      getHomeHederData = await _repo.getHomeHederApi();
    } catch (e) {
      print("ReservedRides API ERROR: $e");
    }
    loading = false;
    notifyListeners();
  }

  NewOrderModel? getNewOrderData;

  Future<void> fetchNewOrderData() async {
    loading = true;
    notifyListeners();
    try {
      getNewOrderData = await _repo.getNewOrderApi();
    } catch (e) {
      print("ReservedRides API ERROR: $e");
    }
    loading = false;
    notifyListeners();
  }


  Future<void> fetchOnGoingOrderData() async {
    loading = true;
    notifyListeners();
    try {
      getNewOrderData = await _repo.OnGoingOrderApi();
    } catch (e) {
      print("ReservedRides API ERROR: $e");
    }
    loading = false;
    notifyListeners();
  }


  bool isLoading = false;
  HomeActiveStatusModel? activeStatusModel;

  Future<void> changeDriverStatus({
    required String driverId,
    required String status, // "active" / "inactive"
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      activeStatusModel = await _repo.getActiveStatusApi(
        driverId: driverId,
        status: status,
      );

      print("Status Updated Successfully");

    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }



  Future<void> acceptOrderStatus({
    required String orderId,
    required String status,  // "active" / "inactive"
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      activeStatusModel = await _repo.getAcceptOrderStatusApi(
        orderId: orderId,
        status: status,
      );

      print("Status Updated Successfully");
      await fetchNewOrderData();
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


}