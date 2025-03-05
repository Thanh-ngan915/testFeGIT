<%@ page import="vn.edu.hcmuaf.fit.doanweb.models.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Thông tin người dùng</title>
</head>
<body>
<%
    // Lấy thông tin người dùng từ session
    User user = (User) session.getAttribute("user");
    if (user != null) {
        String username = user.getUsername();
        String phone = user.getPhone();
        String email = user.getEmail();
%>
<div class="container">
    <h1>Thông tin cá nhân</h1>
    <h2>Username: <%= username %></h2>
    <h2>Phone: <%= phone %></h2>
    <h2>Email: <%= email %></h2>
</div>
<%
} else {
%>
<div class="container">
    <h1>Bạn chưa đăng nhập.</h1>
    <a href="login.jsp">Đăng nhập ngay</a>
</div>
<%
    }
%>
</body>
</html>
