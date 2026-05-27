<%@ page language="java" import="java.util.*,dbutil.*,entity.*,model.*" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>显示所有用户</title>
    <style>
        body { text-align: center; }
        table { width: 50%; margin: 20px auto; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #007bff; color: white; }
        .back { margin-top: 20px; }
        .back a { padding: 8px 15px; background: #28a745; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
    <h2>📋 用户信息列表</h2>
    <%
        Model model = new Model();
        ArrayList<User> arraylist = model.userSelect();
    %>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>姓名</th>
            <th>密码</th>
        </tr>
        <% for(int i = 0; i < arraylist.size(); i++) { %>
        <tr>
            <td><%= arraylist.get(i).getId() %></td>
            <td><%= arraylist.get(i).getName() %></td>
            <td><%= arraylist.get(i).getPassword() %></td>
        </tr>
        <% } %>
    </table>
    <div class="back">
        <a href="index.jsp">← 返回首页</a>
    </div>
</body>
</html>