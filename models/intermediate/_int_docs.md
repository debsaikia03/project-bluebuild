{% docs order_status %}

One of the following values:

| status      | definition                                      |
|-------------|-------------------------------------------------|
| created     | Order has been created.                         |
| approved    | Order has been approved.                        |
| invoiced    | An invoice has been generated for the order.   |
| processing  | Order is currently being processed.             |
| shipped     | Order has been shipped to the customer.         |
| delivered   | Order has been successfully delivered.          |
| unavailable | Ordered item is currently unavailable.          |
| canceled    | Order has been canceled.                        |

{% enddocs %}

{% docs payment_method %}

One of the following values:

| payment_type | definition                                      |
|--------------|-------------------------------------------------|
| credit_card  | Customer made the payment using a credit card. |
| boleto       | Customer made the payment using a boleto.       |
| voucher      | Customer made the payment using a voucher.      |
| debit_card   | Customer made the payment using a debit card.   |
| not_defined  | Payment method has not been defined.             |

{% enddocs %}

