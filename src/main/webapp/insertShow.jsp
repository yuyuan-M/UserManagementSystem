<%@ page language="java" import="java.util.*,dbutil.*,entity.*,model.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>新增结果</title>
    <style>
        body { text-align: center; margin-top: 50px; }
        .success { color: green; }
        .back a { padding: 8px 15px; background: #28a745; color: white; text-decoration: none; border-radius: 5px; margin: 5px; }
    </style>
</head>
<body>
    <h2>➕ 新增用户</h2>
    <%
        request.setCharacterEncoding("utf-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        Model model = new Model();
        int result = model.insert(id, name, password);
        if(result > 0) {
    %>
        <p class="success">✅ 插入成功！</p>
        <p>ID：<%= id %> | 姓名：<%= name %> | 密码：<%= password %></p>
    <% } else { %>
        <p style="color:red;">❌ 插入失败！ID可能已存在</p>
    <% } %>
    <div class="back">
        <a href="insert.jsp">继续新增</a>
        <a href="allShow.jsp">显示所有用户</a>
        <a href="index.jsp">返回首页</a>
    </div>
</body>
</html>