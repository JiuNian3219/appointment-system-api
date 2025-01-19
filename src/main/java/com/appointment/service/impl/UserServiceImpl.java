package com.appointment.service.impl;

import com.appointment.mapper.UserMapper;
import com.appointment.pojo.User;
import com.appointment.service.UserService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {
}
