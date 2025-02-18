package com.appointment.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class AppointmentDetailRequestDto {

    @NotNull(message = "预约id不能为空")
    private String appointmentId;
}
