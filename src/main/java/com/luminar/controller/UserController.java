package com.luminar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.User;
import com.luminar.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // ROOT -> LOGIN PAGE
    @GetMapping("/")
    public ModelAndView index() {
        ModelAndView mav = new ModelAndView("index");
        mav.addObject("command", new User());
        return mav;
    }

    // HANDLE LOGIN
    @PostMapping("/login")
    public String loginUser(@ModelAttribute User user, HttpSession session) {
        User existingUser = userService.getUserByUsername(user.getUsername());
        if (existingUser != null && existingUser.getPassword().equals(user.getPassword())) {
            session.setAttribute("loggedInUser", existingUser);
            return "redirect:/dashboard";
        }
        return "redirect:/?error=true";
    }

    // LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // DASHBOARD
    @GetMapping("/dashboard")
    public ModelAndView dashboard(HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return new ModelAndView("redirect:/");
        }

        // ADMIN DASHBOARD
        if ("admin".equalsIgnoreCase(loggedInUser.getRole())) {
            ModelAndView mav = new ModelAndView("admin_dashboard");
            mav.addObject("user", loggedInUser);
            mav.addObject("users", userService.getAllUsers());
            return mav;
        }

        // PARENT DASHBOARD
        else if ("parent".equalsIgnoreCase(loggedInUser.getRole())) {
            ModelAndView mav = new ModelAndView("parent_dashboard");
            mav.addObject("user", loggedInUser);
            return mav;
        }

        // BABYSITTER DASHBOARD (NEW)
        else if ("babysitter".equalsIgnoreCase(loggedInUser.getRole())) {
            ModelAndView mav = new ModelAndView("babysitter_dashboard");
            mav.addObject("user", loggedInUser);
            return mav;
        }

        // DEFAULT REDIRECT
        return new ModelAndView("redirect:/");
    }

    // ADD USER (ADMIN)
    @GetMapping("/add-user")
    public ModelAndView addUser(HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return new ModelAndView("redirect:/");
        }
        ModelAndView mav = new ModelAndView("add_user");
        mav.addObject("command", new User());
        return mav;
    }

    // SAVE USER
    @PostMapping("/save-user")
    public String saveUser(@ModelAttribute User user, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/";
        }
        userService.saveUser(user);
        return "redirect:/dashboard";
    }

    // EDIT USER
    @GetMapping("/user-update/{id}")
    public ModelAndView getUser(@PathVariable("id") Long id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return new ModelAndView("redirect:/");
        }
        ModelAndView mav = new ModelAndView("add_user");
        mav.addObject("command", userService.getUserById(id));
        return mav;
    }

    // DELETE USER
    @GetMapping("/user-delete/{id}")
    public String deleteUser(@PathVariable("id") Long id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/";
        }
        userService.deleteUser(userService.getUserById(id));
        return "redirect:/dashboard";
    }
}
