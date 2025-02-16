package com.appointment.dto;

import lombok.Data;

@Data
public class AppointmentDto {
    private String id;
    private java.sql.Timestamp appointmentTime;
    private String appointmentContent;
    private String userName;
    private String userIdCard;
    private String userPhone;
    private String userCompany;
    private String professorName;
    private java.sql.Timestamp createTime;
    private java.sql.Timestamp updateTime;
}
