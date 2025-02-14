package com.appointment.pojo;


import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("comment")
public class Comment {

  private String id;
  private int rating;
  private String content;
  private String userId;
  private String professorId;
  private String appointmentId;
  @TableLogic
  private int isDel;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
}
