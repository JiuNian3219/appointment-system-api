package com.appointment.controller;

import com.appointment.model.LoginRequest;
import com.appointment.model.LoginResponse;
import com.appointment.utils.Jwt.JwtRoles;
import com.appointment.utils.Jwt.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
public class UserController {
    
    @Autowired
    private JwtUtil jwtUtil;

    @GetMapping("/")
    public String index() {
        return "这是测试端口";
    }

    @PostMapping("/login")
    public LoginResponse login(@RequestBody LoginRequest request) {
        // 验证用户名和密码
        if ("admin".equals(request.getUsername()) && "123456".equals(request.getPassword())) {
            // 生成token
            String token = jwtUtil.generateToken(request.getUsername(), JwtRoles.USER);
            return new LoginResponse(token, "登录成功");
        } else {
            return new LoginResponse(null, "用户名或密码错误");
        }
    }
} 