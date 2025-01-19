package com.appointment.service.impl;

import com.appointment.mapper.CommentMapper;
import com.appointment.pojo.Comment;
import com.appointment.service.CommentService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class CommentServiceImpl extends ServiceImpl<CommentMapper, Comment> implements CommentService {
}
