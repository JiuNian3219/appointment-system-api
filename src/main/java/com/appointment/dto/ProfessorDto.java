package com.appointment.dto;

import com.appointment.pojo.Professor;
import com.baomidou.mybatisplus.annotation.TableLogic;
import lombok.Data;

/**
 * 专家信息数据传输对象
 */
@Data
public class ProfessorDto {
    private String id;
    private String name;
    private double price;
    private String area;
    private String avatarUrl;
    private String phone;
    private String description;
    private int status;
    private int source;
    private java.sql.Timestamp createTime;
    private java.sql.Timestamp updateTime;
    // 预约数量
    private long appointmentCount;
    // 专家评价等级
    private int evaluationRating;
}
