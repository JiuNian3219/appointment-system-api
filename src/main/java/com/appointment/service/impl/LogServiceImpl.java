package com.appointment.service.impl;

import com.appointment.mapper.LogMapper;
import com.appointment.pojo.Log;
import com.appointment.service.LogService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class LogServiceImpl extends ServiceImpl<LogMapper, Log> implements LogService {
}
