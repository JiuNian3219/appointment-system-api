package com.appointment.dto;

import com.appointment.pojo.User;
import lombok.Data;

/**
 * 用户信息数据传输对象，
 */

@Data
public class UserAuthDto {
    private User userInfo;
    private String token;
}
