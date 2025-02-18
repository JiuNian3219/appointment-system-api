package com.appointment.dto;

import com.appointment.utils.constants.PatternConstants;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import lombok.Data;

@Data
public class UserLoginRequestDto {
    @NotNull(message = "用户名不能为空")
    @Pattern(regexp = PatternConstants.USER_NAME_PATTERN, message = "用户名格式不正确")
    private String name;

    @NotNull(message = "手机号不能为空")
    @Pattern(regexp = PatternConstants.PHONE_PATTERN, message = "手机号格式不正确")
    private String phone;

    @NotNull(message = "验证码不能为空")
    private String code;
}
