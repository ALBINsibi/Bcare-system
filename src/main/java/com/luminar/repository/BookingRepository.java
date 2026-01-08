package com.luminar.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.luminar.entity.BookingDetails;

public interface BookingRepository extends JpaRepository<BookingDetails, Long> {

    // Babysitter: view only their bookings
    List<BookingDetails> findByBabysitter_User_Id(Long userId);
}
