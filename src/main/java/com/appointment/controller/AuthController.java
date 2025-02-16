package com.appointment.controller;

import com.appointment.annotation.RoleRequired;
import com.appointment.dto.UserAuthDto;
import com.appointment.pojo.User;
import com.appointment.result.R;
import com.appointment.service.UserService;
import com.appointment.utils.CodeUtils;
import com.appointment.utils.Jwt.JwtRoles;
import com.appointment.utils.Jwt.JwtUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

@RestController
@Slf4j
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // 验证码过期时间
    private static final long SMS_EXPIRE_TIME = 60 * 5;

    @PostMapping("/user/getSmsCode")
    public R<Object> getSmsCode(@RequestBody Map<String, Object> requestMap) {
        // 获取手机号
        String phone = (String) requestMap.get("phone");
        if (phone == null) {
            return R.error("手机号不能为空");
        }
        // 生成验证码
        String code = CodeUtils.generateValidateCode();
        // 存入redis，设置过期时间
        redisTemplate.opsForValue().set(phone, code, SMS_EXPIRE_TIME, TimeUnit.SECONDS);
        Map<String, String> response = new HashMap<>();
        response.put("code", code);
        return R.success(response);
    }

    @PostMapping("/user/login")
    public R<Object> login(@RequestBody Map<String, Object> requestMap) {
        // 获取用户名，手机号，验证码
        String name = (String) requestMap.get("name");
        String phone = (String) requestMap.get("phone");
        String code = (String) requestMap.get("code");
        if (name == null || phone == null || code == null) {
            return R.error("用户名或手机号或验证码不能为空");
        }
        // 验证验证码
        String redisCode = redisTemplate.opsForValue().get(phone);
        if (!code.equals(redisCode)) {
            return R.error("验证码错误");
        }
        // 验证通过，查询用户
       LambdaQueryWrapper<User> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(User::getPhone, phone);
        User user = userService.getOne(queryWrapper);
        // 判断用户是否存在，不存在则创建
        if (user == null) {
            user = new User();
            user.setName(name);
            user.setPhone(phone);
            userService.save(user);
        } else {
            // 用户存在，检查用户名是否匹配
            if (!user.getName().equals(name)) {
                return R.error("用户名与手机号不匹配");
            }
        }
        // 生成token
        String userId = user.getId();
        String token = jwtUtil.generateToken(userId, JwtRoles.USER);
        // 创建DTO返回
        UserAuthDto userAuthDto = new UserAuthDto();
        userAuthDto.setUserInfo(user);
        userAuthDto.setToken(token);
        return R.success(userAuthDto);
    }

    @RoleRequired(JwtRoles.USER)
    @PostMapping("/user/logout")
    public R<Object> logout(HttpServletRequest request) {
        // 获取token
        String token = (String) request.getAttribute("token");
        if (token == null) {
            return R.error("token不能为空");
        }
        // 添加到黑名单
        boolean flag = jwtUtil.addBlackList(token);
        return flag ? R.success("退出登录成功") : R.error("退出登录失败");
    }

}
