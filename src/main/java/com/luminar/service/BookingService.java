package com.luminar.service;

import java.util.List;
import com.luminar.entity.BookingDetails;

public interface BookingService {

    // ADMIN
    List<BookingDetails> getAllBookings();
    BookingDetails getBookingById(Long id);
    void saveBooking(BookingDetails booking);
    void deleteBooking(Long id);

    // BABYSITTER
    List<BookingDetails> getBookingsForBabysitter(Long userId);
}
