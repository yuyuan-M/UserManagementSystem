## 📌 项目简介
本项目是一个基于 **Java Web + MySQL** 的用户综合管理系统，实现了用户信息的**增、删、改、查**功能，是面向对象软件开发与数据库应用的课程实验案例。

系统采用分层结构设计：
- `dbutil`：数据库连接工具类
- `entity`：用户实体类
- `model`：业务处理类
- `webapp`：JSP 页面，实现前后端交互

---

## 🛠️ 技术栈
- 后端：Java Servlet / JSP
- 数据库：MySQL 8.x
- 数据库连接：JDBC + `mysql-connector-j-8.4.0.jar`
- 服务器：Apache Tomcat
- 开发工具：Eclipse / IntelliJ IDEA

---

## 📁 项目结构
UserManagement/
├── src/main/java/
│ ├── dbutil/
│ │ └── Dbconn.java # 数据库连接工具类
│ ├── entity/
│ │ └── User.java # 用户实体类
│ └── model/
│ └── Model.java # 业务处理类（增删改查）
├── src/main/webapp/
│ ├── WEB-INF/
│ │ ├── lib/
│ │ │ └── mysql-connector-j-8.4.0.jar
│ │ └── web.xml
│ ├── index.jsp # 系统主界面 / 导航页
│ ├── allShow.jsp # 显示所有用户
│ ├── insert.jsp/insertShow.jsp # 添加用户
│ ├── update.jsp/updateShow.jsp # 修改用户
│ ├── dele.jsp/deleShow.jsp # 删除用户
│ ├── search.jsp/showUser.jsp # 查询单个用户
├── user.sql # 数据库建表脚本
└── README.md # 项目说明文档