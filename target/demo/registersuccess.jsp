<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<html>
<head>
    <title>Title</title>
</head>
<body>

<%
    request.setCharacterEncoding("UTF-8");
    out.println("role: " + role);
    
    if(request.getParameter("user")!=null && request.getParameter("pass") != null)
    {
    String sDBDriver = "com.mysql.cj.jdbc.Driver";
	String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
	String username = "root";
	String password = "292066";
	
	//2.装载驱动程序
	try{
		Class.forName(sDBDriver);
	}
	catch(ClassNotFoundException ex){
		System.err.println(ex.getMessage());
	}
	
		//3.建立数据库连接
		Connection conn = DriverManager.getConnection(sConnStr,username,password);
		
		//4.创建Statement
		Statement stmt = conn.createStatement();

        if(role.equals("user")) {
            String sql = "INSERT INTO user (uname, password) VALUES ('"+user+"', '"+pass+"')";
            stmt.executeUpdate(sql);
        } else if (role.equals("courier")) {
            String sql = "INSERT INTO courier (cname, password) VALUES ('"+user+"', '"+pass+"')";
            stmt.executeUpdate(sql);
        } 

    }
%>
<h2>恭喜成功注册<%=role%> </h2><br>
您的用户名是：<%=user%> <br>
您的密码是：<%=pass%><br>

<a href="login.jsp">返回登录界面</a>
</body>
</html>

