import 'package:cafe_manager/src/internal.dart';
import 'package:cafe_manager/src/constants.dart';
import 'package:test/test.dart';
//primer commit
void main() {
  group('Cafe Shop Domain Models', () {
    test('Menu Item (Product) should be created with correct properties', () {
      final product = Product(
        id: AppConstants.defaultProduct1Id,
        name: AppConstants.defaultProduct1Name,
        price: AppConstants.defaultProduct1Price,
        stock: AppConstants.defaultProduct1Stock,
        category: AppConstants.defaultProduct1Category,
        dateAdded: DateTime(2024, 1, 15),
      );
      expect(product.id, AppConstants.defaultProduct1Id);
      expect(product.name, AppConstants.defaultProduct1Name);
      expect(product.price, AppConstants.defaultProduct1Price);
      expect(product.stock, AppConstants.defaultProduct1Stock);
      expect(product.category, AppConstants.defaultProduct1Category);
    });

    test('Customer should be created with correct properties', () {
      final customer = Customer(
        id: 1001,
        name: 'Emma Williams',
        phone: '555-1234',
        email: 'emma.w@email.com',
        registeredDate: DateTime(2024, 1, 10),
        totalSpent: 125.50,
      );
      expect(customer.id, 1001);
      expect(customer.name, 'Emma Williams');
      expect(customer.phone, '555-1234');
      expect(customer.totalSpent, 125.50);
    });

    test('Cafe Order should be created with correct properties', () {
      final order = Order(
        id: 5001,
        customerId: 1001,
        productId: 101,
        quantity: 2,
        totalPrice: 7.00,
        status: 'Ready',
        orderDate: DateTime(2024, 10, 1),
      );
      expect(order.id, 5001);
      expect(order.customerId, 1001);
      expect(order.productId, 101);
      expect(order.quantity, 2);
      expect(order.status, 'Ready');
    });
  });

  group('Cafe Helper Functions', () {
    test('findProductById should return menu item when exists', () {
      final products = [
        Product(
          id: 101,
          name: 'Espresso',
          price: 3.50,
          stock: 100,
          category: 'Coffee',
          dateAdded: DateTime.now(),
        ),
      ];
      final result = findProductById(products, 101);
      expect(result, isNotNull);
      expect(result!.name, 'Espresso');
    });

    test('findProductById should return null when menu item does not exist', () {
      final products = [
        Product(
          id: 101,
          name: 'Espresso',
          price: 3.50,
          stock: 100,
          category: 'Coffee',
          dateAdded: DateTime.now(),
        ),
      ];
      final result = findProductById(products, 999);
      expect(result, isNull);
    });

    test('findCustomerById should return customer when exists', () {
      final customers = [
        Customer(
          id: 1001,
          name: 'Emma Williams',
          phone: '555-1234',
          email: 'emma.w@email.com',
          registeredDate: DateTime.now(),
        ),
      ];
      final result = findCustomerById(customers, 1001);
      expect(result, isNotNull);
      expect(result!.name, 'Emma Williams');
    });

    test('findCustomerById should return null when customer does not exist', () {
      final customers = [
        Customer(
          id: 1001,
          name: 'Emma Williams',
          phone: '555-1234',
          email: 'emma.w@email.com',
          registeredDate: DateTime.now(),
        ),
      ];
      final result = findCustomerById(customers, 9999);
      expect(result, isNull);
    });

    test('hassufficientStock should return true when stock is available', () {
      final product = Product(
        id: 101,
        name: 'Cappuccino',
        price: 4.99,
        stock: 100,
        category: 'Coffee',
        dateAdded: DateTime.now(),
      );
      expect(hassufficientStock(product, 50), isTrue);
    });

    test('hassufficientStock should return false when stock is insufficient', () {
      final product = Product(
        id: 101,
        name: 'Cappuccino',
        price: 4.99,
        stock: 10,
        category: 'Electronics',
        dateAdded: DateTime.now(),
      );
      expect(hassufficientStock(product, 50), isFalse);
    });

    test('updateProductStock should decrease stock correctly', () {
      final product = Product(
        id: 101,
        name: 'Mouse',
        price: 29.99,
        stock: 100,
        category: 'Electronics',
        dateAdded: DateTime.now(),
      );
      updateProductStock(product, 25);
      expect(product.stock, 75);
    });

    test('calculateTotalRevenue should sum all completed orders', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1002,
          productId: 102,
          quantity: 5,
          totalPrice: 74.95,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1003,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Pending',
          orderDate: DateTime.now(),
        ),
      ];
      final revenue = calculateTotalRevenue(orders);
      expect(revenue, 134.93);
    });

    test('calculateAverageOrderValue should calculate correctly', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1002,
          productId: 102,
          quantity: 5,
          totalPrice: 74.95,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
      ];
      final avgValue = calculateAverageOrderValue(orders);
      expect(avgValue, 67.465);
    });

    test('calculateCustomerTotalSpending should sum customer orders', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1001,
          productId: 102,
          quantity: 1,
          totalPrice: 14.99,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1002,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
      ];
      final spending = calculateCustomerTotalSpending(orders, 1001);
      expect(spending, 74.97);
    });

    test('getCustomerOrderCount should return correct count', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1001,
          productId: 102,
          quantity: 1,
          totalPrice: 14.99,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1002,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Completed',
          orderDate: DateTime.now(),
        ),
      ];
      expect(getCustomerOrderCount(orders, 1001), 2);
      expect(getCustomerOrderCount(orders, 1002), 1);
      expect(getCustomerOrderCount(orders, 9999), 0);
    });
  });
}
