package com.appointment.pojo;


import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("professor")
public class Professor {

  private String id;
  private String name;
  private double price;
  private String areaId;
  private String avatarUrl;
  private String phone;
  private String description;
  @TableLogic
  private int isDel;
  private int status;
  private int source;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
