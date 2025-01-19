package com.appointment.service.impl;

import com.appointment.mapper.AppointmentMapper;
import com.appointment.pojo.Appointment;
import com.appointment.service.AppointmentService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class AppointmentServiceImpl extends ServiceImpl<AppointmentMapper, Appointment> implements AppointmentService {
}
