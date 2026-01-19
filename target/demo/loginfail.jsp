<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录失败</title>
    <!-- 引入 Bootstrap 5 样式 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body{
            background:url("images/komari.jpg") no-repeat center center fixed;
            background-size:cover;
        }
        .title{
            font-size:38px;
            font-weight:bold;
            color:#fff;
            text-shadow:1px 1px 5px #000;
            margin-top:40px;
        }
        .form-box{
            background:rgba(255,255,255,.92);
            border-radius:10px;
            padding:20px;
            margin-top:24px;
        }
    </style>
</head>
<body class="bg-light">

<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="text-center">
        <div class="alert alert-danger fw-bold fs-4" role="alert">
            登录失败
        </div>
        <a href="login.jsp" class="btn btn-warning btn-sm mt-3">
            返回登录页面
        </a>
    </div>
</div>

<!-- 可选：引入 Bootstrap JS 脚本 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


