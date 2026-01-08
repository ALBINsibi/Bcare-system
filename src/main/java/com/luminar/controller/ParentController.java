package com.luminar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import com.luminar.entity.ParentDetails;
import com.luminar.entity.User;
import com.luminar.service.ParentDetailsService;
import com.luminar.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ParentController {

    @Autowired
    private ParentDetailsService parentService;

    @Autowired
    private UserService userService;

    //  List all parents
    @GetMapping("/parents")
    public ModelAndView listParents(HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("parent_list");
        mav.addObject("parents", parentService.getAllParents());
        return mav;
    }

    //  Add new parent
    @GetMapping("/parent-add")
    public ModelAndView addParent(HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ModelAndView mav = new ModelAndView("parent_form");
        mav.addObject("parent", new ParentDetails());
        mav.addObject("users", userService.getAllUsers()); 
        return mav;
    }

    //  Save or update parent
    @PostMapping("/parent-save")
    public String saveParent(@ModelAttribute("parent") ParentDetails parent, @RequestParam("userId") Long userId) {
        // Link parent to selected user
        User user = userService.getUserById(userId);
        parent.setUser(user);

        parentService.saveParent(parent);
        return "redirect:/parents";
    }

    //  Edit parent
    @GetMapping("/parent-edit/{id}")
    public ModelAndView editParent(@PathVariable("id") Long id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return new ModelAndView("redirect:/");
        }

        ParentDetails parent = parentService.getParentById(id);

        ModelAndView mav = new ModelAndView("parent_form");
        mav.addObject("parent", parent);
        mav.addObject("users", userService.getAllUsers()); 
        return mav;
    }

    //  Delete parent
    @GetMapping("/parent-delete/{id}")
    public String deleteParent(@PathVariable("id") Long id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"admin".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/";
        }

        parentService.deleteParent(id);
        return "redirect:/parents";
    }
}
