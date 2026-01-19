<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登入界面</title>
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
    <div class="card shadow p-4" style="min-width: 350px;">
        <h2 class="text-center mb-4">登录界面</h2>
        <form method="post" action="check.jsp">
            <div class="mb-3">
                <label for="user" class="form-label">用户名</label>
                <input type="text" name="user" id="user" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="pass" class="form-label">密码</label>
                <input type="password" name="pass" id="pass" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="role" class="form-label">角色</label>
                <select name="role" id="role" class="form-select">
                    <option value="user">用户</option>
                    <option value="courier">快递员</option>
                    <option value="admin">管理员</option>
                </select>
            </div>
            <div class="d-grid mb-3">
                <button type="submit" class="btn btn-primary">登入</button>
            </div>
            <div class="text-center">
                <a href="register.jsp" class="link-secondary">没有账号？注册</a>
            </div>
        </form>
    </div>
</div>
<!-- 引入 Bootstrap 5 脚本（可选） -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
