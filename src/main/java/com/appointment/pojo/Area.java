package com.appointment.pojo;

import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("area")
public class Area {
    private String id;
    private String area;
    private String areaDisplayUrl;
    @TableLogic
    private int isDel;
    private java.sql.Timestamp createTime;
    private java.sql.Timestamp updateTime;
}
