package com.luminar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.luminar.entity.PaymentDetails;
import com.luminar.service.PaymentService;
import com.luminar.service.BookingService;

@Controller
@RequestMapping("/payments")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private BookingService bookingService;

    // ---------- LIST PAYMENTS----------
    @GetMapping
    public String listPayments(Model model) {
        model.addAttribute("payments", paymentService.getAllPayments());
        return "payment_list";
    }

    // ---------- NEW PAYMENT FORM ----------
    @GetMapping("/new")
    public String createPaymentForm(Model model) {
        model.addAttribute("payment", new PaymentDetails());
        model.addAttribute("bookings", bookingService.getAllBookings());
        return "payment_form";
    }

    // ---------- SAVE PAYMENT---------
    @PostMapping("/save")
    public String savePayment(@ModelAttribute PaymentDetails payment) {

        // booking.bookingId is already set by Spring
        paymentService.savePayment(payment);

        return "redirect:/payments";
    }

    // ---------- EDIT PAYMENT----------
    @GetMapping("/edit/{id}")
    public String editPaymentForm(@PathVariable Long id, Model model) {
        model.addAttribute("payment", paymentService.getPaymentById(id));
        model.addAttribute("bookings", bookingService.getAllBookings());
        return "payment_form";
    }

    // ---------- DELETE PAYMENT----------
    @GetMapping("/delete/{id}")
    public String deletePayment(@PathVariable Long id) {
        paymentService.deletePayment(id);
        return "redirect:/payments";
    }
}
