<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>用户综合管理系统</title>
    <style>
        body { font-family: Arial; margin: 50px; text-align: center; }
        h1 { color: #333; }
        .menu { margin-top: 30px; }
        .menu a { 
            display: inline-block; 
            margin: 10px; 
            padding: 10px 25px; 
            background: #007bff; 
            color: white; 
            text-decoration: none; 
            border-radius: 5px;
        }
        .menu a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <h1>📋 用户综合管理系统</h1>
    <div class="menu">
        <a href="allShow.jsp">📋 显示所有用户</a>
        <a href="search.jsp">🔍 查询用户</a>
        <a href="insert.jsp">➕ 新增用户</a>
        <a href="update.jsp">✏️ 修改用户</a>
        <a href="dele.jsp">🗑️ 删除用户</a>
    </div>
</body>
</html>