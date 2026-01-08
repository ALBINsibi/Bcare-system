package com.luminar.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.BookingDetails;
import com.luminar.entity.User;
import com.luminar.service.BookingService;
import com.luminar.service.ParentDetailsService;
import com.luminar.service.BabysitterDetailsService;

import jakarta.servlet.http.HttpSession;

@Controller
public class BookingController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private ParentDetailsService parentDetailsService;

    @Autowired
    private BabysitterDetailsService babysitterDetailsService;

    
    // ADMIN
   

    @GetMapping("/bookings")
    public ModelAndView listBookings() {
        ModelAndView mav = new ModelAndView("booking_list");
        mav.addObject("bookings", bookingService.getAllBookings());
        return mav;
    }

    @GetMapping("/booking-add")
    public ModelAndView addBooking() {
        ModelAndView mav = new ModelAndView("booking_form");
        mav.addObject("booking", new BookingDetails());
        mav.addObject("parents", parentDetailsService.getAllParents());
        mav.addObject("babysitters", babysitterDetailsService.getAllBabysitters());
        return mav;
    }

    @GetMapping("/booking-edit/{id}")
    public ModelAndView editBooking(@PathVariable Long id) {
        ModelAndView mav = new ModelAndView("booking_form");
        BookingDetails booking = bookingService.getBookingById(id);
        mav.addObject("booking", booking);
        mav.addObject("parents", parentDetailsService.getAllParents());
        mav.addObject("babysitters", babysitterDetailsService.getAllBabysitters());
        return mav;
    }

    @PostMapping("/booking-save")
    public String saveBooking(@ModelAttribute BookingDetails booking,
                              @RequestParam Long parentId,
                              @RequestParam Long babysitterId) {

        booking.setParent(parentDetailsService.getParentById(parentId));
        booking.setBabysitter(babysitterDetailsService.getBabysitterById(babysitterId));
        bookingService.saveBooking(booking);

        return "redirect:/bookings";
    }

    @GetMapping("/booking-delete/{id}")
    public String deleteBooking(@PathVariable Long id) {
        bookingService.deleteBooking(id);
        return "redirect:/bookings";
    }


    // PARENT
   

    @GetMapping("/new-booking")
    public ModelAndView newBooking(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"parent".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("parent_booking_form");
        mav.addObject("booking", new BookingDetails());
        mav.addObject("babysitters", babysitterDetailsService.getAllBabysitters());
        return mav;
    }

    @PostMapping("/new-booking-save")
    public ModelAndView saveParentBooking(@ModelAttribute BookingDetails booking,
                                          @RequestParam Long babysitterId,
                                          HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"parent".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        booking.setParent(parentDetailsService.getParentById(user.getId()));
        booking.setBabysitter(babysitterDetailsService.getBabysitterById(babysitterId));

        bookingService.saveBooking(booking);

        ModelAndView mav = new ModelAndView("parent_booking_details");
        mav.addObject("booking", booking);
        return mav;
    }

    // BABYSITTER
    

    @GetMapping("/babysitter/bookings")
    public ModelAndView viewMyBookings(HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"babysitter".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        List<BookingDetails> myBookings =
                bookingService.getBookingsForBabysitter(user.getId());

        ModelAndView mav = new ModelAndView("babysitter_bookings");
        mav.addObject("bookings", myBookings);
        return mav;
    }
}
