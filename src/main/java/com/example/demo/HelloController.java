package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    public static final String MESSAGE = "Hello, World! GitOps CI/CD project by Darina Andreichykova-Mkrtchian!";

    @GetMapping("/")
    public String hello() {
        return MESSAGE;
    }
}
