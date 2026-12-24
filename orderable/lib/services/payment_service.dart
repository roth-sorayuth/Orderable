import 'package:orderly/models/payment.dart';
import 'package:orderly/utils/money.dart';
import 'package:uuid/uuid.dart';


class PaymentService {
  final List<Payment> payments = [
  Payment(
    id: 'P-001',
    orderId: 'O-002',
    totalAmount: 25.00,
    amountPaid: 30.00,
    change: 5.00,
  ),
];

  final Uuid _uuid = Uuid();

  Payment processPayment({
    String? paymentId,
    required String orderId,
    required double amountPaid,
    required double totalOrderPrice,
  }) {
    String id = (paymentId ?? _uuid.v4()).trim();
    if (id.isEmpty) {
      throw Exception('Payment id cannot be empty.');
    }
    if (orderId.trim().isEmpty) {
      throw Exception('Order id cannot be empty.');
    }
    if (amountPaid.isNaN || amountPaid.isInfinite || amountPaid < 0) {
      throw Exception('Amount paid must be a valid non-negative number.');
    }
    if (totalOrderPrice.isNaN ||
        totalOrderPrice.isInfinite ||
        totalOrderPrice < 0) {
      throw Exception('Total order price must be a valid non-negative number.');
    }

    Payment? existing = _findPaymentOrNull(id: id);
    if (existing != null) {
      throw Exception('Payment with id $id already exists.');
    }
    Payment? existingForOrder = getPaymentForOrder(orderId: orderId);
    if (existingForOrder != null) {
      throw Exception('Order $orderId already has a payment.');
    }

    double roundedTotal = roundMoney(totalOrderPrice);
    double roundedPaid = roundMoney(amountPaid);
    if (roundedPaid < roundedTotal) {
      throw Exception('Not enough money to pay.');
    }

    double change = roundMoney(roundedPaid - roundedTotal);
    Payment payment = Payment(
      id: id,
      orderId: orderId.trim(),
      totalAmount: roundedTotal,
      amountPaid: roundedPaid,
      change: change,
    );
    payments.add(payment);
    return payment;
  }

  Payment? getPayment({required String paymentId}) {
    return _findPaymentOrNull(id: paymentId);
  }

  Payment? getPaymentForOrder({required String orderId}) {
    for (Payment payment in payments) {
      if (payment.orderId == orderId) {
        return payment;
      }
    }
    return null;
  }

  Payment? _findPaymentOrNull({required String id}) {
    for (Payment payment in payments) {
      if (payment.id == id) {
        return payment;
      }
    }
    return null;
  }
}
