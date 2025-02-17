package com.appointment.dto;

import lombok.Data;

@Data
public class ProfessorAuthDto {
    private ProfessorDto professorInfo;
    private String token;
}
