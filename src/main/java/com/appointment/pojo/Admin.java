package com.appointment.pojo;

import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("admin")
public class Admin {

  private String id;
  private String name;
  private String password;
  private int type;
  @TableLogic
  private int isDel;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
