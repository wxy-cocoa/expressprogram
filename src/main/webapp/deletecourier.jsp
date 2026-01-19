<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<html>
<head>
    <title>Title</title>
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
<body>
<%
    String courierId = request.getParameter("userId");

    String sDBDriver = "com.mysql.cj.jdbc.Driver";
    String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    String username = "root";
    String password = "123456";

    //2.装载驱动程序
    try {
        Class.forName(sDBDriver);
    } catch (ClassNotFoundException ex) {
        out.println("数据库驱动加载失败: " + ex.getMessage());
        return;
    }

    //3.建立数据库连接
    Connection conn = DriverManager.getConnection(sConnStr, username, password);

    //4.创建Statement
    Statement stmt = conn.createStatement();

    //5.执行SQL语句
    String ssql="SELECT * FROM package WHERE courier_id = '" + courierId + "'";
    ResultSet rs=stmt.executeQuery(ssql);
    if(!rs.next()) {
        String sql = "DELETE FROM courier WHERE courier_id = '" + courierId + "'";
        int rowsAffected = stmt.executeUpdate(sql);

        if (rowsAffected > 0) {
            out.println("<h2 align='center'>快递员删除成功</h2>");
        } else {
            out.println("<h2 align='center'>快递员删除失败，可能不存在</h2>");
        }
    }else{
        out.println("此快递员有包裹，不能删除");
    }

    //6.关闭连接
    stmt.close();
    conn.close();
%>
<h3 align="center"><a href="adminServlet.jsp" style="color:#FAAF46; font-size:10px">返回管理员页面</a></h3>
</body>
</html>
