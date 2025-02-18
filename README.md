# 预约系统

这是一个基于 Spring Boot 和 MyBatis-Plus 的预约系统，使用 JWT 进行身份认证，数据库为 MySQL。

## 技术栈

- Java
- Spring Boot
- MyBatis-Plus
- JWT
- MySQL
- Maven

## 快速开始

### 环境要求

- JDK 11+
- Maven 3.6+
- MySQL 5.7+

### 配置数据库

1. 创建数据库：

    运行sql文件夹下的`appointment.sql`文件，创建数据库和表

2. 修改配置：

   在 src/main/resources/application.yml 文件中配置数据库连接信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/appointment_system?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password
```

3. 修改 JWT 密钥：

   在 src/main/resources/application.yml 文件中配置 JWT 密钥：

```
jwt:
  secret: your_secret
```

4. 修改redis配置：

   在 src/main/resources/application.yml 文件中配置 redis 连接信息：

```yaml
spring:
  redis:
    host: localhost
    port: 63799 # 默认端口为6379
    password: your_password
```

### 运行项目

```shell
mvn spring-boot:run
```