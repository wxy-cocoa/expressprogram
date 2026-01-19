<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<html>
<head>
    <title>登入成功界面</title>
    <style type="text/css">
        .center{
            text-align:center;
            margin-top: 50px;
        }
        .fon{
            font-size: 40px;
        }
        body{
            background: url("images/index.jpg");
            background-size: 100% 100%;
        }
        input {
            background-color: transparent;
            outline: none;
            color: black;
        }

    </style>
</head>
<body>
<div class="center">
    <p class="fon">登入成功界面</p>
    <p class="fon1">恭喜您成功登入，欢迎使用</p>
</div>
<%  request.setCharacterEncoding("UTF-8");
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
	
	try{
		//3.建立数据库连接
		Connection conn = DriverManager.getConnection(sConnStr,username,password);
		
		//4.创建Statement
		Statement stmt = conn.createStatement();
		
		
		//5.执行SQL语句
		String sql = "SELECT uname FROM users";
		ResultSet rs = stmt.executeQuery(sql);
		  while (rs.next()) {
        // 获取字段值
        String name = rs.getString("uname");
        out.println(name);
       
    }
		stmt.close();
		// Statement stm = conn.createStatement();
		// sql="INSERT INTO t_books (name, author, price) VALUES ('1','2','3')";

		// int result = stm.executeUpdate(sql);

		// out.println("插入成功，影响行数：" + result);

      
	}
	catch(SQLException el){
		out.println(el);
	}
	finally{
		
	}
	
%>
</body>
</html>
