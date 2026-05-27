<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>查询用户</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        .container { width: 300px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        input { padding: 8px; margin: 5px; }
        .back { margin-top: 20px; }
        a { color: #007bff; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <h2>🔍 查询用户</h2>
        <form action="showUser.jsp" method="post">
            <label>请输入用户ID：</label>
            <input type="text" name="id">
            <input type="submit" value="查询">
        </form>
        <div class="back">
            <a href="index.jsp">← 返回首页</a>
        </div>
    </div>
</body>
</html>