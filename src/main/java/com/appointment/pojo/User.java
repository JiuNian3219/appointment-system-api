package com.appointment.pojo;


import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("user")
public class User {

  private String id;
  private String name;
  private String phone;
  private String company;
  private String avatarUrl;
  private String idCard;
  @TableLogic
  private int isDel;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
