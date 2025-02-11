package com.appointment.service.impl;

import com.appointment.mapper.AreaMapper;
import com.appointment.pojo.Area;
import com.appointment.service.AreaService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class AreaServiceImpl extends ServiceImpl<AreaMapper, Area> implements AreaService {
}
