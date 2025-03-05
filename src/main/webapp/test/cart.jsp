<%@ page contentType="text/html;charset=UTF-8"  %>
<html>
<head>
    <title>Giỏ Hàng</title>
</head>
<body>
<h1>Giỏ Hàng</h1>
<table>
    <tr>
        <th>Sản phẩm</th>
        <th>Số lượng</th>
    </tr>
    <c:forEach var="item" items="${cartItems}">
        <tr>
            <td>${item.productId}</td>
            <td>${item.quantity}</td>
        </tr>
    </c:forEach>
</table>
<a href="index.jsp">Tiếp tục mua sắm</a>
</body>
</html>