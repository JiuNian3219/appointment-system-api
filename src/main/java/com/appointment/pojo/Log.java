package com.appointment.pojo;


import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("log")
public class Log {

  private String id;
  private String appointmentId;
  private int auditingStatus;
  @TableLogic
  private int isDel;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
