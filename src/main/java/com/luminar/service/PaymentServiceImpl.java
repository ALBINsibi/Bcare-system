package com.luminar.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.luminar.entity.PaymentDetails;
import com.luminar.repository.PaymentRepository;

@Service
public class PaymentServiceImpl implements PaymentService {

    @Autowired
    private PaymentRepository paymentRepo;

    @Override
    public List<PaymentDetails> getAllPayments() {
        return paymentRepo.findAll();
    }

    @Override
    public PaymentDetails getPaymentById(Long id) {
        return paymentRepo.findById(id).orElse(null);
    }

    @Override
    public void savePayment(PaymentDetails payment) {
        paymentRepo.save(payment);
    }

    @Override
    public void deletePayment(Long id) {
        paymentRepo.deleteById(id);
    }
}
