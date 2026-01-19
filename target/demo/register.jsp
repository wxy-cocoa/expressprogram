<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>注册界面</title>
    <!-- Bootstrap 5 样式 -->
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
    <div class="card shadow p-4" style="min-width:380px;">
        <h2 class="text-center mb-4">注册界面</h2>

        <!-- 保留原有 method / action -->
        <form method="post" action="">
            <div class="mb-3">
                <label class="form-label">用户名</label>
                <input type="text" name="user" size="20" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">密码</label>
                <input type="password" name="pass" size="20" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">角色</label>
                <select name="role" class="form-select">
                    <option value="user">用户</option>
                    <option value="courier">快递员</option>
                </select>
            </div>

            <div class="d-flex gap-2 mb-3">
                <button type="submit" value="register" class="btn btn-success flex-fill">注册</button>
                <button type="reset" value="reset" class="btn btn-secondary flex-fill">重置</button>
            </div>

            <!-- =========  以下 Java 逻辑完全保留，未做任何更改  ========= -->
            <%
                request.setCharacterEncoding("UTF-8");
                String sDBDriver = "com.mysql.cj.jdbc.Driver";
                String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
                String username = "root";
                String password = "123456";

                // 2.装载驱动程序
                try{
                    Class.forName(sDBDriver);
                }
                catch(ClassNotFoundException ex){
                    //                System.err.println(ex.getMessage());
                }
                // 3.建立数据库连接
                Connection conn = DriverManager.getConnection(sConnStr,username,password);

                // 4.创建Statement
                Statement stmt = conn.createStatement();

                String user=request.getParameter("user");
                String pass=request.getParameter("pass");
                String role=request.getParameter("role");
                String sql = "";
                if(user != null && !user.isEmpty() && pass != null && !pass.isEmpty()) {
                    if(role.equals("user")) {
                        sql="SELECT * FROM user WHERE username='"+user+"'";
                        ResultSet rs=stmt.executeQuery(sql);
                        if(rs.next())
                            out.println("<div class=\"alert alert-danger\">已有用户名，请重新输入</div>");
                        else{
                            sql = "INSERT INTO user (username, password) VALUES ('"+user+"', '"+pass+"')";
                            stmt.executeUpdate(sql);
                        }
                    } else if (role.equals("courier")) {
                        sql="SELECT * FROM courier WHERE username='"+user+"'";
                        ResultSet rs1=stmt.executeQuery(sql);
                        if(rs1.next())
                            out.println("<div class=\"alert alert-danger\">已有用户名，请重新输入</div>");
                        else {
                            sql = "INSERT INTO courier (username, password) VALUES ('"+user+"', '"+pass+"')";
                            stmt.executeUpdate(sql);
                        }
                    }
                    out.println("<div class=\"alert alert-success mt-3\">恭喜成功注册 "+ role +"</div>");
                    out.println("您的用户名是：" + user + "<br>");
                    out.println("您的密码是：" + pass + "<br>");
                } else if(request.getParameter("user") != null) {   // 表示提交过但为空
                    out.println("<div class=\"alert alert-danger\">用户名或密码不能为空</div>");
                }
            %>
            <!-- =========  Java 逻辑结束  ========= -->
        </form>

        <div class="text-center mt-3">
            <a href="login.jsp" class="link-primary">返回登录界面</a>
        </div>
    </div>
</div>

<!-- 可选：Bootstrap 5 脚本 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

