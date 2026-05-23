import 'package:delivery_boy_flutter/features/auth/data/models/rider_model.dart';
import 'package:delivery_boy_flutter/features/home/data/models/dashboard_stats.dart';
import 'package:delivery_boy_flutter/features/home/data/models/active_delivery.dart';
import 'package:delivery_boy_flutter/features/orders/data/models/order_model.dart';
import 'package:delivery_boy_flutter/features/orders/data/models/order_status.dart';
import 'package:delivery_boy_flutter/features/earnings/data/models/earnings_model.dart';

class MockData {
  MockData._();

  static RiderModel get rider => const RiderModel(
        id: 'RDR001',
        name: 'Rajesh Kumar',
        phone: '+91 98765 43210',
        email: 'rajesh.kumar@khanamart.com',
        deliveryId: 'KM-2024-001',
        rating: 4.8,
        totalDeliveries: 1247,
        isVerified: true,
        isOnline: true,
      );

  static DashboardStats get dashboardStats => const DashboardStats(
        totalOrders: 12,
        completedOrders: 9,
        pendingOrders: 3,
        todayEarnings: 1850.0,
        weeklyEarnings: 12400.0,
        onlineHours: '6h 32m',
      );

  static ActiveDelivery get activeDelivery => const ActiveDelivery(
        orderId: 'ORD-7842',
        customerName: 'Priya Sharma',
        pickupAddress: 'Biryani Blues, Sector 18, Noida',
        dropAddress: 'Tower B, Flat 402, Gaur City 2, Greater Noida',
        status: OrderStatus.pickedUp,
        estimatedTime: '15 min',
        distance: 4.2,
      );

  static List<OrderModel> get recentOrders => [
        OrderModel(
          id: 'ORD-7842',
          customerName: 'Priya Sharma',
          customerPhone: '+91 87654 32109',
          customerAddress: 'Tower B, Flat 402, Gaur City 2, Greater Noida',
          storeName: 'Biryani Blues',
          storeAddress: 'Sector 18, Noida',
          items: const [
            OrderItem(name: 'Hyderabadi Biryani', quantity: 2, price: 350),
            OrderItem(name: 'Raita', quantity: 1, price: 60),
          ],
          totalAmount: 760,
          deliveryFee: 40,
          tip: 20,
          status: OrderStatus.pickedUp,
          createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
          distance: 4.2,
        ),
        OrderModel(
          id: 'ORD-7841',
          customerName: 'Amit Patel',
          customerPhone: '+91 99887 76655',
          customerAddress: 'B-12, Amrapali Silicon City, Sector 76, Noida',
          storeName: 'Dominos Pizza',
          storeAddress: 'Sector 62, Noida',
          items: const [
            OrderItem(name: 'Farmhouse Pizza (L)', quantity: 1, price: 599),
            OrderItem(name: 'Garlic Bread', quantity: 1, price: 149),
          ],
          totalAmount: 748,
          deliveryFee: 30,
          tip: 50,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          deliveredAt: DateTime.now().subtract(const Duration(minutes: 20)),
          distance: 3.1,
        ),
        OrderModel(
          id: 'ORD-7840',
          customerName: 'Sneha Gupta',
          customerPhone: '+91 77889 00112',
          customerAddress: 'D-405, Supertech Capetown, Sector 74, Noida',
          storeName: 'Haldirams',
          storeAddress: 'Sector 18, Noida',
          items: const [
            OrderItem(name: 'Chole Bhature', quantity: 2, price: 180),
            OrderItem(name: 'Gulab Jamun (4pc)', quantity: 1, price: 120),
          ],
          totalAmount: 480,
          deliveryFee: 35,
          tip: 0,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
          deliveredAt: DateTime.now().subtract(const Duration(hours: 2)),
          distance: 5.8,
        ),
        OrderModel(
          id: 'ORD-7839',
          customerName: 'Vikram Singh',
          customerPhone: '+91 88990 11223',
          customerAddress: 'Flat 201, ATS Greens, Sector 50, Noida',
          storeName: 'McDonalds',
          storeAddress: 'DLF Mall, Sector 18, Noida',
          items: const [
            OrderItem(name: 'McSpicy Paneer', quantity: 2, price: 219),
            OrderItem(name: 'Fries (L)', quantity: 2, price: 149),
            OrderItem(name: 'Coke', quantity: 2, price: 80),
          ],
          totalAmount: 896,
          deliveryFee: 25,
          tip: 30,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(hours: 5)),
          deliveredAt:
              DateTime.now().subtract(const Duration(hours: 4, minutes: 30)),
          distance: 2.5,
        ),
        OrderModel(
          id: 'ORD-7838',
          customerName: 'Neha Verma',
          customerPhone: '+91 66778 99001',
          customerAddress: 'House 45, Sector 41, Noida',
          storeName: 'Subway',
          storeAddress: 'Sector 38A, Noida',
          items: const [
            OrderItem(name: 'Veggie Delite Sub', quantity: 1, price: 249),
          ],
          totalAmount: 249,
          deliveryFee: 20,
          tip: 10,
          status: OrderStatus.pending,
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
          distance: 1.8,
        ),
      ];

  static List<OrderModel> get orderHistory => [
        OrderModel(
          id: 'ORD-7835',
          customerName: 'Ravi Shankar',
          customerPhone: '+91 99001 22334',
          customerAddress: 'F-12, Jaypee Greens, Greater Noida',
          storeName: 'Pizza Hut',
          storeAddress: 'Sector 137, Noida',
          items: const [
            OrderItem(name: 'Margherita Pizza (M)', quantity: 1, price: 399),
            OrderItem(name: 'Pepsi (500ml)', quantity: 2, price: 60),
          ],
          totalAmount: 519,
          deliveryFee: 30,
          tip: 20,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
          deliveredAt:
              DateTime.now().subtract(const Duration(days: 1, hours: 2)),
          distance: 6.3,
        ),
        OrderModel(
          id: 'ORD-7830',
          customerName: 'Ankita Desai',
          customerPhone: '+91 88776 55443',
          customerAddress: 'Tower A, Ace City, Sector 1, Greater Noida West',
          storeName: 'KFC',
          storeAddress: 'Gaur City Mall, Greater Noida West',
          items: const [
            OrderItem(name: 'Chicken Zinger', quantity: 2, price: 249),
            OrderItem(name: 'Hot Wings (6pc)', quantity: 1, price: 199),
          ],
          totalAmount: 697,
          deliveryFee: 35,
          tip: 40,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 1)),
          deliveredAt: DateTime.now().subtract(const Duration(days: 2)),
          distance: 3.7,
        ),
        OrderModel(
          id: 'ORD-7825',
          customerName: 'Mohit Agarwal',
          customerPhone: '+91 77665 44332',
          customerAddress: 'B-22, Paramount Emotions, Sector 1, Greater Noida',
          storeName: 'Bikanervala',
          storeAddress: 'Sector 18, Noida',
          items: const [
            OrderItem(name: 'Paneer Tikka', quantity: 1, price: 280),
            OrderItem(name: 'Butter Naan', quantity: 4, price: 45),
            OrderItem(name: 'Dal Makhani', quantity: 1, price: 220),
          ],
          totalAmount: 680,
          deliveryFee: 40,
          tip: 0,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
          deliveredAt:
              DateTime.now().subtract(const Duration(days: 3, hours: 4)),
          distance: 8.1,
        ),
        OrderModel(
          id: 'ORD-7820',
          customerName: 'Divya Kapoor',
          customerPhone: '+91 66554 33221',
          customerAddress: 'C-15, Amrapali Dream Valley, Sector 75, Noida',
          storeName: 'Starbucks',
          storeAddress: 'DLF Mall, Sector 18, Noida',
          items: const [
            OrderItem(
                name: 'Caramel Frappuccino', quantity: 2, price: 395),
            OrderItem(name: 'Chocolate Croissant', quantity: 2, price: 275),
          ],
          totalAmount: 1340,
          deliveryFee: 50,
          tip: 100,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 4, hours: 2)),
          deliveredAt:
              DateTime.now().subtract(const Duration(days: 4, hours: 1)),
          distance: 4.5,
        ),
        OrderModel(
          id: 'ORD-7815',
          customerName: 'Sanjay Mehra',
          customerPhone: '+91 55443 22110',
          customerAddress: 'Plot 78, Sector 44, Noida',
          storeName: 'Burger King',
          storeAddress: 'Gardens Galleria, Sector 38, Noida',
          items: const [
            OrderItem(name: 'Whopper Meal', quantity: 1, price: 349),
            OrderItem(name: 'Chicken Fries', quantity: 1, price: 149),
          ],
          totalAmount: 498,
          deliveryFee: 25,
          tip: 30,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 5, hours: 6)),
          deliveredAt:
              DateTime.now().subtract(const Duration(days: 5, hours: 5)),
          distance: 2.9,
        ),
      ];

  static EarningsModel get earnings {
    final now = DateTime.now();
    return EarningsModel(
      totalEarnings: 45670,
      todayEarnings: 1850,
      weeklyEarnings: 12400,
      monthlyEarnings: 45670,
      rewardPoints: 2340,
      totalDeliveries: 1247,
      dailyBreakdown: [
        DailyEarning(
            date: now.subtract(const Duration(days: 6)),
            amount: 1620,
            deliveries: 8),
        DailyEarning(
            date: now.subtract(const Duration(days: 5)),
            amount: 2100,
            deliveries: 11),
        DailyEarning(
            date: now.subtract(const Duration(days: 4)),
            amount: 1480,
            deliveries: 7),
        DailyEarning(
            date: now.subtract(const Duration(days: 3)),
            amount: 1950,
            deliveries: 10),
        DailyEarning(
            date: now.subtract(const Duration(days: 2)),
            amount: 2340,
            deliveries: 12),
        DailyEarning(
            date: now.subtract(const Duration(days: 1)),
            amount: 1060,
            deliveries: 5),
        DailyEarning(date: now, amount: 1850, deliveries: 9),
      ],
    );
  }

  static List<Map<String, String>> get notifications => [
        {
          'title': 'New Order Alert!',
          'body': 'Order #ORD-7842 is waiting for pickup at Biryani Blues',
          'time': '2 min ago',
          'type': 'order',
        },
        {
          'title': 'Weekly Bonus Unlocked 🎉',
          'body':
              'Congratulations! You\'ve completed 50 deliveries this week. ₹500 bonus added!',
          'time': '1 hour ago',
          'type': 'reward',
        },
        {
          'title': 'Document Expiring Soon',
          'body':
              'Your driving license expires in 15 days. Please update it to continue deliveries.',
          'time': '3 hours ago',
          'type': 'warning',
        },
        {
          'title': 'Payment Processed',
          'body':
              '₹12,400 has been transferred to your bank account for last week\'s deliveries.',
          'time': 'Yesterday',
          'type': 'payment',
        },
        {
          'title': 'Surge Pricing Active! 🔥',
          'body':
              'High demand in Sector 18 area. Earn 1.5x on your next 3 deliveries.',
          'time': 'Yesterday',
          'type': 'promo',
        },
      ];

  static List<Map<String, String>> get faqItems => [
        {
          'question': 'How do I accept an order?',
          'answer':
              'When a new order is assigned to you, you\'ll receive a notification. Tap "Accept" within 30 seconds to confirm. The order will then appear in your active deliveries.',
        },
        {
          'question': 'How are delivery fees calculated?',
          'answer':
              'Delivery fees are based on the distance between the restaurant and the customer. Base fee starts at ₹20, with ₹5 added per km. Surge pricing may apply during peak hours.',
        },
        {
          'question': 'When do I receive my payments?',
          'answer':
              'Payments are processed weekly every Monday. Your earnings from the previous week (Mon-Sun) will be transferred to your registered bank account within 24-48 hours.',
        },
        {
          'question': 'What if a customer is not available?',
          'answer':
              'Try calling the customer using the in-app call button. Wait for 5 minutes. If unreachable, mark the order as "Customer Unavailable" and follow the return-to-store instructions.',
        },
        {
          'question': 'How do I update my documents?',
          'answer':
              'Go to Profile > Documents. Tap on the document you want to update, upload a clear photo of the new document, and wait for verification (usually takes 24 hours).',
        },
      ];
}
