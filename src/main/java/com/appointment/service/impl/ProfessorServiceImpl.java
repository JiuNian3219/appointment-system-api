package com.appointment.service.impl;

import com.appointment.mapper.ProfessorMapper;
import com.appointment.pojo.Professor;
import com.appointment.service.ProfessorService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class ProfessorServiceImpl extends ServiceImpl<ProfessorMapper, Professor> implements ProfessorService {
}
