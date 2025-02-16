package com.appointment.dto;

import lombok.Data;

/**
 * 预约信息数据传输对象
 */
@Data
public class SimpleAppointmentDto {
    private String id;
    private java.sql.Timestamp appointmentTime;
    private String appointmentContent;
    private String professorName;
    private int lastAuditingStatus;
}
