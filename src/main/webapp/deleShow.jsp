<%@ page language="java" import="java.util.*,dbutil.*,entity.*,model.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>删除结果</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        .success { color: green; }
        .error { color: red; }
        .back a { padding: 8px 15px; background: #28a745; color: white; text-decoration: none; border-radius: 5px; margin: 5px; }
    </style>
</head>
<body>
    <h2>🗑️ 删除用户</h2>
    <%
        int id = Integer.parseInt(request.getParameter("id"));
        Model model = new Model();
        int result = model.delete(id);
        if(result > 0) {
    %>
        <p class="success">✅ 删除成功！用户ID <%= id %> 已被删除</p>
    <% } else { %>
        <p class="error">❌ 删除失败！用户ID <%= id %> 不存在</p>
    <% } %>
    <div class="back">
        <a href="dele.jsp">继续删除</a>
        <a href="allShow.jsp">显示所有用户</a>
        <a href="index.jsp">返回首页</a>
    </div>
</body>
</html>