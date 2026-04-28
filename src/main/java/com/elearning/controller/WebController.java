package com.elearning.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class WebController {

    @GetMapping({"/", "/index"})
    public String index() { return "index"; }

    @GetMapping("/login")
    public String login() { return "login"; }

    @GetMapping("/register")
    public String register() { return "register"; }

    @GetMapping("/catalogue")
    public String catalogue() { return "catalogue"; }

    @GetMapping("/course/{id}")
    public String courseDetail() { return "course-detail"; }

    @GetMapping("/apprenant/dashboard")
    public String apprenantDashboard() { return "apprenant/dashboard"; }

    @GetMapping("/apprenant/learn/{courseId}")
    public String learn() { return "apprenant/learn"; }

    @GetMapping("/apprenant/quiz/{quizId}")
    public String quiz() { return "apprenant/quiz"; }

    @GetMapping("/apprenant/results")
    public String results() { return "apprenant/results"; }

    @GetMapping("/formateur/dashboard")
    public String formateurDashboard() { return "formateur/dashboard"; }

    @GetMapping("/formateur/course/new")
    public String newCourse() { return "formateur/course-form"; }

    @GetMapping("/formateur/course/{id}/edit")
    public String editCourse() { return "formateur/course-form"; }

    @GetMapping("/formateur/course/{id}/manage")
    public String manageCourse() { return "formateur/course-manage"; }

    @GetMapping("/admin/dashboard")
    public String adminDashboard() { return "admin/dashboard"; }
}
