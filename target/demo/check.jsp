<%--
  Created by IntelliJ IDEA.
  User: 小熊
  Date: 2022/3/24
  Time: 15:53
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<form method="post" action="">
    <%
        String user=request.getParameter("user");
        String pass=request.getParameter("pass");
        String role=request.getParameter("role");
        // String name=request.getParameter("user");
        //session.setAttribute("user", user);
        //session.setAttribute("role", role);
        // String password1=request.getParameter("pass");
        //session.setAttribute("pass", pass);
        String sDBDriver = "com.mysql.cj.jdbc.Driver";
	String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
	String username = "root";
	String password = "123456";
	
	//2.装载驱动程序
	try{
		Class.forName(sDBDriver);
	}
	catch(ClassNotFoundException ex){
//		System.err.println(ex.getMessage());
	}
	
		//3.建立数据库连接
		Connection conn = DriverManager.getConnection(sConnStr,username,password);
		
		//4.创建Statement
		Statement stmt = conn.createStatement();
		
		//5.执行SQL语句
        ResultSet rs = null;
        if (role.equals("user")) {
            // 用户登录
            String sql = "SELECT * FROM user WHERE username = '"+user+"' AND password = '"+pass+"'";
            rs = stmt.executeQuery(sql);
        } else if (role.equals("courier")) {
            // 快递员登录
            String sql = "SELECT * FROM courier WHERE username = '"+user+"' AND password = '"+pass+"'";
            rs = stmt.executeQuery(sql);
        } else{
            // 管理员登录
            String sql = "SELECT * FROM admin WHERE username = '"+user+"' AND password = '"+pass+"'";
            rs = stmt.executeQuery(sql);
        }
	
        // 获取字段值
        if(rs.next()) {
        if(role.equals("user"))
        response.sendRedirect("userServlet.jsp?uid=" + rs.getString("user_id"));
        else if(role.equals("courier"))
        response.sendRedirect("courierServlet.jsp");
        else response.sendRedirect("adminServlet.jsp");
        }
        else
        response.sendRedirect("loginfail.jsp");
        
    %>
</form>
</body>
</html>