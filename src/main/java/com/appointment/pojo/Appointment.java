package com.appointment.pojo;


public class Appointment {

  private String id;
  private long status;
  private java.sql.Timestamp createTime;
  private java.sql.Timestamp updateTime;
  private java.sql.Timestamp appointTime;
  private java.sql.Timestamp passTime;
  private String event;
  private String userId;
  private String expertId;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public long getStatus() {
    return status;
  }

  public void setStatus(long status) {
    this.status = status;
  }


  public java.sql.Timestamp getCreateTime() {
    return createTime;
  }

  public void setCreateTime(java.sql.Timestamp createTime) {
    this.createTime = createTime;
  }


  public java.sql.Timestamp getUpdateTime() {
    return updateTime;
  }

  public void setUpdateTime(java.sql.Timestamp updateTime) {
    this.updateTime = updateTime;
  }


  public java.sql.Timestamp getAppointTime() {
    return appointTime;
  }

  public void setAppointTime(java.sql.Timestamp appointTime) {
    this.appointTime = appointTime;
  }


  public java.sql.Timestamp getPassTime() {
    return passTime;
  }

  public void setPassTime(java.sql.Timestamp passTime) {
    this.passTime = passTime;
  }


  public String getEvent() {
    return event;
  }

  public void setEvent(String event) {
    this.event = event;
  }


  public String getUserId() {
    return userId;
  }

  public void setUserId(String userId) {
    this.userId = userId;
  }


  public String getExpertId() {
    return expertId;
  }

  public void setExpertId(String expertId) {
    this.expertId = expertId;
  }

}
