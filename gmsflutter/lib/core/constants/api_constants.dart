import 'package:flutter/foundation.dart';

class ApiConstants {
  ApiConstants._();


  // Host & Base URLs

  static String get host {
    if (kIsWeb) {
      return 'localhost';
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return '10.0.2.2';
      case TargetPlatform.iOS:
        return 'localhost';
      default:
      // Windows / macOS / Linux
        return 'localhost';
    }
  }

  static String get baseUrl => 'http://$host:8085/api/';
  static String get imageUrl => 'http://$host:8085/images/';


  // Auth

  static const String login = 'auth/login';


  // Dashboards (Role Based)

  static const String merchandiserDashboard = 'dashboard/merchandiser';
  static const String purchaseDashboard = 'dashboard/purchase';
  static const String storeDashboard = 'dashboard/store';
  static const String productionDashboard = 'dashboard/production';


  // Merchandising

  static const String buyers = 'buyers';
  static const String styles = 'styles';
  static const String orders = 'orders';
  static const String uoms = 'uoms';
  static const String bom = 'bom-views';


  // Procurement

  static const String vendors = 'vendors';
  static const String storeRequisitions = 'store-requisitions';
  static const String purchaseOrders = 'purchase-orders';
  static const String grns = 'grns';


  // Inventory

  static const String items = 'items';
  static const String stocks = 'stocks';
  static const String materialIssues = 'material-issues';


  // Production - Cutting

  static const String cuttingPlans = 'cutting-plans';
  static const String dayWiseCuttingProduction = 'day-wise-cutting-production';
  static const String cuttingDashboard = 'dashboard/cutting';


  // Production - Sewing

  static const String sewingPlans = 'sewing-plans';
  static const String dayWiseSewingProduction = 'day-wise-sewing-productions';
  static const String sewingDashboard = 'dashboard/sewing';


  // Production - Finishing

  static const String finishingPlans = 'finishing-plans';
  static const String dayWiseFinishingProduction = 'day-wise-finishing-productions';
  static const String finishingDashboard = 'dashboard/finishing';


  // Production - Packing

  static const String packingPlans = 'packing-plans';
  static const String dayWisePackingProduction = 'day-wise-packing-productions';
  static const String packingDashboard = 'dashboard/packing';


  // Shipment

  static const String shipments = 'shipments';
  static const String shipmentDashboard = 'dashboard/shipment';

  // General Admin Dashboard
  static const String dashboard = 'dashboard';
}