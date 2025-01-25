package com.appointment.pojo;

import com.baomidou.mybatisplus.annotation.TableLogic;
import lombok.Data;

@Data
public class Area {
    private String id;
    private String area;
    private String areaDisplayUrl;
    @TableLogic
    private int isDel;
    private java.sql.Timestamp createTime;
    private java.sql.Timestamp updateTime;
}
