package com.appointment.controller;

import com.appointment.result.R;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {
    
    @GetMapping("/hello")
    public R<String> hello() {
        return R.success("跨域成功");
    }
} 