<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix = "fmt" uri = "http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tố Cáo Sản Phẩm</title>
    <style>
        body {
            font-family: sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f9f9f9;
        }
        .container {
            width: 400px;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #fff;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            position: relative;
        }
        h2{
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        .form-group{
            position: relative;
            margin-bottom: 20px;
        }
        label {
            position: absolute;
            top: -10px;
            left: 0;
            font-size: 14px;
            background: white;
            padding: 0 5px;
            color: #555;
        }
        input[type="text"],
        input[type="file"],
        textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            resize: none;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
        }
        button:hover{
            background-color: #45a049;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Tố Cáo Sản Phẩm</h2>
    <div class="form-group">
        <label for="order_id">Mã đơn hàng:</label>
        <input type="text" id="order_id" name="order_id">
    </div>

    <div class="form-group">
        <label for="evidence">Minh chứng:</label>
        <input type="file" id="evidence" name="evidence">
    </div>

   <div class="form-group">
       <label for="content">Nội dung tố cáo:</label>
       <textarea id="content" name="content"></textarea>
   </div>

    <button type="submit">Gửi báo cáo</button>
</div>
</body>
</html>
