package com.appointment.pojo;


import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("appointment")
public class Appointment {

  private String id;
  private java.sql.Timestamp appointmentTime;
  private String appointmentContent;
  private String userId;
  private String userName;
  private String userIdCard;
  private String userPhone;
  private String userCompany;
  private String professorId;
  @TableLogic
  private int isDel;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
