<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>删除用户</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        .container { width: 350px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        input { padding: 8px; margin: 5px; width: 200px; }
        .warning { color: red; }
        .back { margin-top: 20px; }
        a { color: #007bff; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <h2>🗑️ 删除用户</h2>
        <p class="warning">⚠️ 警告：删除操作不可恢复！</p>
        <form action="deleShow.jsp" method="post">
            <label>根据ID删除：</label>
            <input type="text" name="id" required>
            <input type="submit" value="确认删除" onclick="return confirm('确定要删除该用户吗？')">
        </form>
        <div class="back">
            <a href="index.jsp">← 返回首页</a>
        </div>
    </div>
</body>
</html>