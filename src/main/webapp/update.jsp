<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>修改用户</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        .container { width: 350px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        input { padding: 8px; margin: 5px; width: 200px; }
        .back { margin-top: 20px; }
        a { color: #007bff; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <h2>✏️ 修改用户</h2>
        <p>根据ID修改姓名和密码</p>
        <form action="updateShow.jsp" method="post">
            <label>请输入ID：</label> 
            <input type="text" name="id" required><br/>
            <label>请输入新姓名：</label>
            <input type="text" name="name" required><br/>
            <label>请输入新密码：</label>
            <input type="text" name="password" required><br/>
            <input type="submit" value="提交">
        </form>
        <div class="back">
            <a href="index.jsp">← 返回首页</a>
        </div>
    </div>
</body>
</html>