<%@ page import="entity.User, model.Model" %>
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>查询结果</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        table { width: 300px; margin: 20px auto; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #007bff; color: white; }
        .back a { padding: 8px 15px; background: #007bff; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
    <h2>🔍 查询结果</h2>
    <%
        int id = Integer.parseInt(request.getParameter("id"));
        Model model = new Model();
        User user = model.load(id);
        if(user != null) {
    %>
    <table border="1">
        <tr><th>ID</th><td><%= user.getId() %></td></tr>
        <tr><th>姓名</th><td><%= user.getName() %></td></tr>
        <tr><th>密码</th><td><%= user.getPassword() %></td></tr>
    </table>
    <% } else { %>
        <p style="color:red;">❌ 未找到ID为 <%= id %> 的用户！</p>
    <% } %>
    <div class="back">
        <a href="search.jsp">返回查询</a>
        <a href="index.jsp">返回首页</a>
    </div>
</body>
</html>