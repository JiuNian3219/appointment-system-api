package com.appointment.service.impl;

import com.appointment.mapper.AdminMapper;
import com.appointment.pojo.Admin;
import com.appointment.service.AdminService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class AdminServiceImpl extends ServiceImpl<AdminMapper, Admin> implements AdminService {
}
