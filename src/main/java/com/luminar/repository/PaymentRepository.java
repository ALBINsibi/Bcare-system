package com.luminar.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.luminar.entity.PaymentDetails;

public interface PaymentRepository extends JpaRepository<PaymentDetails, Long> {
}
