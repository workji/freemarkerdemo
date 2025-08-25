package org.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class Page {
    @GetMapping("/home")
    public String home(Model model) {
        model.addAttribute("rightTemplate", "/pages/home.ftl");
        return "common/base";
    }
}
