package com.appointment.interceptor;

import com.appointment.utils.Jwt.JwtUtil;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Component
@Slf4j
public class JwtInterceptor implements HandlerInterceptor {

    @Autowired
    private JwtUtil jwtUtil;

    private static final String OPTIONS = "OPTIONS";

    private static final String BEARER_PREFIX = "Bearer ";

    private static final String AUTHORIZATION_HEADER = "Authorization";

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        // 放行OPTIONS请求
        // 为了解决跨域问题，浏览器会先发送一个OPTIONS请求，如果不放行，后续请求会被拦截
        if (OPTIONS.equals(request.getMethod())) {
            return true;
        }

        // 获取token
        String token = request.getHeader(AUTHORIZATION_HEADER);
        if (token != null && token.startsWith(BEARER_PREFIX)) {
            token = token.substring(BEARER_PREFIX.length());
            // 验证token
            if (jwtUtil.validateToken(token)) {
                return true;
            }
        }

        // 记录未授权访问
        log.warn("Unauthorized access attempt to: {}", request.getRequestURI());
        // 设置 401 状态码
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        return false;
    }


} 