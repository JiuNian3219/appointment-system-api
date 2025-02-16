package com.appointment.dto;

import com.appointment.pojo.Appointment;
import com.appointment.pojo.Log;
import lombok.Data;

import java.util.List;

@Data
public class AppointmentDetailDto {
    private AppointmentDto appointment;
    private List<Log> logList;
}
