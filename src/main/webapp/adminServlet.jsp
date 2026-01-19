<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<html>
<head>
    <title>管理员界面</title>
    <!-- Bootstrap 引入 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style type="text/css">
        body {
            background: url("images/komari.jpg") no-repeat center center fixed;
            background-size: cover;
        }
        .form-control, .btn {
            margin: 5px 0;
        }
        .form-section {
            background-color: rgba(255, 255, 255, 0.85);
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="text-center text-white mb-5">
        <h1 class="display-4">管理员界面</h1>
        <p class="lead">恭喜您成功登入，欢迎使用</p>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>用户信息管理</h3>
            <%
                request.setCharacterEncoding("UTF-8");
                String sDBDriver = "com.mysql.cj.jdbc.Driver";
                String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
                String username = "root";
                String password = "123456";

                try {
                    Class.forName(sDBDriver);
                } catch(ClassNotFoundException ex){
//                    System.err.println(ex.getMessage());
                }

                Connection conn = DriverManager.getConnection(sConnStr,username,password);
                Statement stmt = conn.createStatement();
                String sql = "SELECT * FROM user";
                ResultSet rs = stmt.executeQuery(sql);

                out.println("<div class='mb-3'><label class='form-label fw-bold'>当前用户:</label></div>");
                while(rs.next()) {
                    String userId = rs.getString("user_id");
                    String userName = rs.getString("username");
                    out.println("<div class='d-flex justify-content-between align-items-center mb-2'>" +
                            "<div>用户ID: " + userId + " 用户名称: " + userName + "</div>" +
                            "<a href='deleteuser.jsp?userId=" + userId + "' class='btn btn-danger btn-sm'>删除用户</a>" +
                            "</div>");
                }
            %>
        </form>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>添加用户</h3>
            <input type="text" name="add_username1" class="form-control" placeholder="用户名">
            <input type="password" name="add_password1" class="form-control" placeholder="密码">
            <button type="submit" class="btn btn-primary">添加用户</button>
            <%
                String addUsername = request.getParameter("add_username1");
                String addPassword = request.getParameter("add_password1");
                if(addUsername != null && !addUsername.equals("") && addPassword != null && !addPassword.equals("")) {
                    sql = "SELECT * FROM user WHERE username='" + addUsername + "'";
                    rs = stmt.executeQuery(sql);

                    if(rs.next()) {
                        out.println("<div class='alert alert-warning'>已有用户名，请重新输入</div>");
                    } else {
                        String addSql = "INSERT INTO user (username, password) VALUES ('" + addUsername + "', '" + addPassword + "')";
                        int result = stmt.executeUpdate(addSql);
                        if(result > 0) {
                            out.println("<div class='alert alert-success'>用户添加成功</div>");
                        } else {
                            out.println("<div class='alert alert-danger'>用户添加失败，请重试。</div>");
                        }
                    }
                } else {
                    out.println("<div class='text-muted'>用户名或密码不能为空</div>");
                }
            %>
        </form>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>快递员信息管理</h3>
            <%
                Statement st = conn.createStatement();
                String sql2 = "SELECT * FROM courier";
                ResultSet rs2 = st.executeQuery(sql2);

                out.println("<div class='mb-3'><label class='form-label fw-bold'>当前快递员:</label></div>");
                while(rs2.next()) {
                    String userId = rs2.getString("courier_id");
                    String userName = rs2.getString("username");
                    out.println("<div class='d-flex justify-content-between align-items-center mb-2'>" +
                            "<div>快递员ID: " + userId + " 快递员名称: " + userName + "</div>" +
                            "<a href='deletecourier.jsp?userId=" + userId + "' class='btn btn-danger btn-sm'>删除快递员</a>" +
                            "</div>");
                }
            %>
        </form>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>添加快递员</h3>
            <input type="text" name="add_username2" class="form-control" placeholder="用户名">
            <input type="password" name="add_password2" class="form-control" placeholder="密码">
            <input type="text" name="add_name" class="form-control" placeholder="姓名">
            <button type="submit" class="btn btn-primary">添加快递员</button>
            <%
                String addUsername2 = request.getParameter("add_username2");
                String addPassword2 = request.getParameter("add_password2");
                String addname = request.getParameter("add_name");
                if(addUsername2 != null && !addUsername2.equals("") && addPassword2 != null && !addPassword2.equals("") && addname != null && !addname.equals("")) {
                    sql = "SELECT * FROM courier WHERE username='" + addUsername2 + "'";
                    rs = stmt.executeQuery(sql);
                    if(rs.next())
                        out.println("<div class='alert alert-warning'>已有用户名，请重新输入</div>");
                    else {
                        String addSql2 = "INSERT INTO courier (username, password, name) VALUES ('" + addUsername2 + "', '" + addPassword2 + "','" + addname + "')";
                        int result2 = st.executeUpdate(addSql2);
                        if(result2 > 0) {
                            out.println("<div class='alert alert-success'>快递员添加成功</div>");
                        } else {
                            out.println("<div class='alert alert-danger'>快递员添加失败，请重试。</div>");
                        }
                    }
                } else {
                    out.println("<div class='text-muted'>用户名或密码不能为空</div>");
                }
            %>
        </form>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>快递柜管理</h3>
            <input type="text" name="locker_id" class="form-control" placeholder="快递柜ID">
            <select name="type" class="form-select">
                <option value="可用" selected>可用</option>
                <option value="已满">已满</option>
                <option value="故障">故障</option>
            </select>
            <input type="text" name="location" class="form-control" placeholder="位置">
            <button type="submit" class="btn btn-warning">编辑</button>
            <%
                if(request.getParameter("locker_id") != null && !request.getParameter("locker_id").equals("")) {
                    String sql3 = "UPDATE locker SET status = '" + request.getParameter("type") + "', location = '" + request.getParameter("location") + "' WHERE locker_id = '" + request.getParameter("locker_id") + "'";
                    st.executeUpdate(sql3);
                } else {
                    out.println("<div class='text-danger'>请输入快递柜id</div>");
                }
            %>
        </form>
    </div>

    <div class="form-section">
        <form method="post" action="">
            <h3>包裹信息查询</h3>
            <input type="text" name="select" class="form-control" placeholder="关键词">
            <select name="type" class="form-select">
                <option value="no" selected>无</option>
                <option value="name">物品名称</option>
                <option value="courier_id">快递员id</option>
                <option value="user_id">用户id</option>
                <option value="locker_id">快递柜id</option>
                <option value="company">公司名称</option>
                <option value="status">取件状态</option>
                <option value="delivery_time">存入时间</option>
            </select>
            <button type="submit" class="btn btn-info mt-2">查询</button>
            <%
                String like = request.getParameter("select");
                String type = request.getParameter("type");
                String ssql = "";
                if(type == null) type = "no";
                if(!type.equals("no")){
                    ssql = "SELECT * FROM package WHERE " + type + " LIKE '%" + like + "%'";
                } else {
                    ssql = "SELECT * FROM package WHERE name LIKE '%" + like + "%' OR courier_id LIKE '%" + like + "%' OR user_id LIKE '%" + like + "%' OR locker_id LIKE '%" + like + "%' OR company LIKE '%" + like + "%' OR status LIKE '%" + like + "%' OR delivery_time LIKE '%" + like + "%'";
                }
                ResultSet rss = stmt.executeQuery(ssql);
                while(rss.next()) {
                    out.println("<div class='mt-3'><h5>查询结果:</h5>");
                    out.println("<p>包裹ID: " + rss.getInt("package_id") + "</p>");
                    out.println("<p>物品名称: " + rss.getString("name") + "</p>");
                    out.println("<p>快递员ID: " + rss.getString("courier_id") + "</p>");
                    out.println("<p>用户ID: " + rss.getString("user_id") + "</p>");
                    out.println("<p>快递柜ID: " + rss.getString("locker_id") + "</p>");
                    out.println("<p>公司名称: " + rss.getString("company") + "</p>");
                    out.println("<p>取件状态: " + rss.getString("status") + "</p>");
                    out.println("<p>存入时间: " + rss.getString("delivery_time") + "</p></div>");
                }
            %>
        </form>
    </div>
</div>
</body>
</html>
