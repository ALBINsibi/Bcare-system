package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.BookingDetails;
import com.luminar.repository.BookingRepository;

@Service
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingRepository bookingRepository;

    // ADMIN
    @Override
    public List<BookingDetails> getAllBookings() {
        return bookingRepository.findAll();
    }

    @Override
    public BookingDetails getBookingById(Long id) {
        return bookingRepository.findById(id).orElse(null);
    }

    @Override
    public void saveBooking(BookingDetails booking) {
        bookingRepository.save(booking);
    }

    @Override
    public void deleteBooking(Long id) {
        bookingRepository.deleteById(id);
    }

    // BABYSITTER
    @Override
    public List<BookingDetails> getBookingsForBabysitter(Long userId) {
        return bookingRepository.findByBabysitter_User_Id(userId);
    }
}
