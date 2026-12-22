import 'package:orderly/services/payment_service.dart';
import 'package:test/test.dart';

void main() {

  test('success payment', () {
    final paymentService = PaymentService();
    final payment = paymentService.processPayment(
      paymentId: 'payment1',
      orderId: 'order1',
      amountPaid: 100.0,
      totalOrderPrice: 90.0,
    );

    expect(paymentService.payments.length, 1);
    expect(payment.id, 'payment1');
    expect(payment.orderId, 'order1');
    expect(payment.totalAmount, 90.0);
    expect(payment.amountPaid, 100.0);
    expect(payment.change, 10.0);
    expect(paymentService.getPayment(paymentId: 'payment1'), payment);
    expect(paymentService.getPaymentForOrder(orderId: 'order1'), payment);
  });

  test('not enough money throws exception', () {
    final paymentService = PaymentService();

    expect(
      () => paymentService.processPayment(
        paymentId: 'payment1',
        orderId: 'order1',
        amountPaid: 100.0,
        totalOrderPrice: 200.0,
      ),
      throwsException,
    );
  });

  test('negative or NaN amounts throw exception', () {
    final paymentService = PaymentService();

    expect(
      () => paymentService.processPayment(
        orderId: 'order1',
        amountPaid: -5.0,
        totalOrderPrice: 10.0,
      ),
      throwsException,
    );
    expect(
      () => paymentService.processPayment(
        orderId: 'order1',
        amountPaid: double.nan,
        totalOrderPrice: 10.0,
      ),
      throwsException,
    );
  });
}
