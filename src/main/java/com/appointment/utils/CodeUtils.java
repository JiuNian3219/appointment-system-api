package com.appointment.utils;

import java.util.Random;

/**
 * 随机生成验证码工具类
 */
public class CodeUtils {
    /**
     * 生成4位数随机验证码
     *
     * @return 4位数随机验证码
     */
    public static String generateValidateCode() {
        int code = new Random().nextInt(9999);//生成随机数，最大为9999
        if (code < 1000) {
            code = code + 1000;//保证随机数为4位数字
        }
        return String.valueOf(code).trim();
    }
}