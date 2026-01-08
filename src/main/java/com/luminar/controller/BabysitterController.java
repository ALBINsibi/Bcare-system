package com.luminar.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.BabysitterDetails;
import com.luminar.entity.BookingDetails;
import com.luminar.entity.User;
import com.luminar.service.BabysitterDetailsService;
import com.luminar.service.BookingService;
import com.luminar.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class BabysitterController {

    @Autowired
    private BabysitterDetailsService babysitterService;

    @Autowired
    private UserService userService;

    @Autowired
    private BookingService bookingService;

   
    // ADMIN
    
    @GetMapping("/babysitters")
    public ModelAndView listBabysitters(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("babysitter_list");
        mav.addObject("babysitters", babysitterService.getAllBabysitters());
        return mav;
    }

    @GetMapping("/babysitter-add")
    public ModelAndView addBabysitter(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("babysitter_form");
        mav.addObject("babysitter", new BabysitterDetails());
        mav.addObject("users", userService.getAllUsers());
        return mav;
    }

    @PostMapping("/babysitter-save")
    public String saveBabysitter(@ModelAttribute("babysitter") BabysitterDetails babysitter,
                                 @RequestParam("userId") Long userId,
                                 HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return "redirect:/";
        }

        babysitter.setUser(userService.getUserById(userId));
        babysitterService.saveBabysitter(babysitter);
        return "redirect:/babysitters";
    }

    @GetMapping("/babysitter-edit/{id}")
    public ModelAndView editBabysitter(@PathVariable Long id, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("babysitter_form");
        mav.addObject("babysitter", babysitterService.getBabysitterById(id));
        mav.addObject("users", userService.getAllUsers());
        return mav;
    }

    @GetMapping("/babysitter-delete/{id}")
    public String deleteBabysitter(@PathVariable Long id, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            return "redirect:/";
        }

        babysitterService.deleteBabysitter(id);
        return "redirect:/babysitters";
    }


    // PARENT 

    @GetMapping("/view-babysitters")
    public ModelAndView viewBabysittersForParent(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"parent".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("view_babysitters"); // JSP for parents
        mav.addObject("babysitters", babysitterService.getAllBabysitters());
        return mav;
    }

    
    // BABYSITTER
    
    @GetMapping("/babysitter/my-bookings")
    public ModelAndView viewMyBookings(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"babysitter".equalsIgnoreCase(user.getRole())) {
            return new ModelAndView("redirect:/");
        }

        // Fetch bookings directly via BookingService using the babysitter's user id
        List<BookingDetails> myBookings = bookingService.getBookingsForBabysitter(user.getId());

        ModelAndView mav = new ModelAndView("babysitter_dash_check");
        mav.addObject("bookings", myBookings);
        mav.addObject("user", user); // for dashboard greeting
        return mav;
    }
}
