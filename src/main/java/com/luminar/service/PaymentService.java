package com.luminar.service;

import java.util.List;
import com.luminar.entity.PaymentDetails;

public interface PaymentService {

    List<PaymentDetails> getAllPayments();
    PaymentDetails getPaymentById(Long id);
    void savePayment(PaymentDetails payment);
    void deletePayment(Long id);
}
