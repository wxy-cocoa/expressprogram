<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登入成功界面</title>
    <!-- Bootstrap 5 样式 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url("images/komari.jpg") no-repeat center center fixed;
            background-size: cover;
        }
        .form-box {
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 10px;
            padding: 20px;
            margin-top: 20px;
        }
        .title {
            font-size: 36px;
            font-weight: bold;
            color: white;
            text-shadow: 1px 1px 5px #000;
            text-align: center;
            margin-top: 40px;
        }
    </style>
</head>
<body>
<div class="container">
    <p class="title">登入成功界面</p>
    <p class="text-center text-white fs-5">恭喜您成功登入，欢迎使用</p>

    <div class="row justify-content-center">
        <div class="col-md-6 form-box">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">请输入查询内容：</label>
                    <input type="text" name="select" class="form-control">
                </div>
                <div class="mb-3">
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
                </div>
                <button type="submit" value="select" class="btn btn-primary w-100">查询</button>
            </form>
        </div>

        <div class="col-md-6 form-box">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">请输入包裹ID或取件码以取包裹：</label>
                    <input type="text" name="pickup" class="form-control">
                </div>
                <div class="mb-3">
                    <select name="type1" class="form-select">
                        <option value="package_id" selected>id取件</option>
                        <option value="pickup_code">取件码取件</option>
                    </select>
                </div>
                <button type="submit" value="pickup" class="btn btn-success w-100">取包裹</button>
            </form>
        </div>

        <div class="col-md-6 form-box">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">请输入用户名称查询取件记录：</label>
                    <input type="text" name="pickup_record" class="form-control">
                </div>
                <button type="submit" value="pickup_record" class="btn btn-info w-100 text-white">查询取件记录</button>
            </form>
        </div>

        <div class="col-md-6 form-box">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">可在下面输入用户反馈：</label>
                    <input type="text" name="feedback" class="form-control">
                    <input type="hidden" name="uid" value="test_user_id"> <!-- 示例传入 uid -->
                </div>
                <button type="submit" value="feedback" class="btn btn-warning w-100">提交反馈</button>
            </form>
        </div>
    </div>

    <%
        request.setCharacterEncoding("UTF-8");
        String sDBDriver = "com.mysql.cj.jdbc.Driver";
        String sConnStr = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
        String username = "root";
        String password = "123456";

        try { Class.forName(sDBDriver); } catch(ClassNotFoundException ex) {}

        Connection conn = DriverManager.getConnection(sConnStr, username, password);
        Statement stmt = conn.createStatement();

        String like = request.getParameter("select");
        String type = request.getParameter("type");
        if(type==null) type="no";

        String sql = "";
        if(!type.equals("no")){
            sql="SELECT * FROM package WHERE "+type+" LIKE '%"+like+"%'";
        } else {
            sql="SELECT * FROM package WHERE name LIKE '%"+like+"%' OR courier_id LIKE '%"+like+"%' OR user_id LIKE '%"+like+"%' OR locker_id LIKE '%"+like+"%' OR company LIKE '%"+like+"%' OR status LIKE '%"+like+"%' OR delivery_time LIKE '%"+like+"%'";
        }

        ResultSet rs = stmt.executeQuery(sql);
        boolean hasResult = false;
        StringBuilder tableHTML = new StringBuilder();

// 1. 表头
        tableHTML.append("<div class='mt-4 bg-white rounded p-3'><h5>查询结果：</h5>");
        tableHTML.append("<div class='table-responsive'>");          // 让表格在小屏里横向滚动
        tableHTML.append("<table class='table table-bordered table-hover table-sm mb-0'>");
        tableHTML.append("<thead class='table-light'><tr>")
                .append("<th>包裹ID</th>")
                .append("<th>物品名称</th>")
                .append("<th>用户ID</th>")
                .append("<th>快递员ID</th>")
                .append("<th>公司</th>")
                .append("<th>存入时间</th>")
                .append("<th>状态</th>")
                .append("</tr></thead><tbody>");

// 2. 数据行
        while (rs.next()) {
            hasResult = true;
            int id= rs.getInt("package_id");
            String name=rs.getString("name");
            String userId=rs.getString("user_id");
            String courierId=rs.getString("courier_id");
            String company=rs.getString("company");
            String deliveryTime=rs.getString("delivery_time");
            String status=rs.getString("status");

            tableHTML.append("<tr>")
                    .append("<td>").append(id).append("</td>")
                    .append("<td>").append(name).append("</td>")
                    .append("<td>").append(userId).append("</td>")
                    .append("<td>").append(courierId).append("</td>")
                    .append("<td>").append(company).append("</td>")
                    .append("<td>").append(deliveryTime).append("</td>")
                    .append("<td>").append(status).append("</td>")
                    .append("</tr>");
        }
        tableHTML.append("</tbody></table></div></div>");

// 3. 与原逻辑保持一致
        if (like != null && !like.trim().equals("")) {
            if (hasResult) {
                out.println(tableHTML.toString());
            } else {
                out.println("<div class='alert alert-warning mt-3'>未查询到相关记录。</div>");
            }
        }


        Statement st = conn.createStatement();
        String userId = "";
        String pickup = request.getParameter("pickup");
        String type1 = request.getParameter("type1");
        boolean flag = true;

        if (pickup != null && !pickup.equals("")) {
            if (type1 != null && type1.equals("pickup_code")) {
                String pickupCodeSql = "SELECT * FROM package WHERE package_id=(SELECT package_id FROM delivery_record WHERE pickup_code='" + pickup + "')";
                rs = st.executeQuery(pickupCodeSql);
                if (rs.next()) {
                    if (rs.getString("status").equals("已取件")) {
                        out.println("<div class='alert alert-danger mt-3'>该包裹已被取件，请勿重复取件。</div>");
                        flag = false;
                    }
                    pickup = String.valueOf(rs.getInt("package_id"));
                } else {
                    out.println("<div class='alert alert-danger mt-3'>未找到对应的取件码，请检查后重试。</div>");
                }
            } else {
                String pickupIdSql = "SELECT * FROM package WHERE package_id=" + pickup;
                rs = st.executeQuery(pickupIdSql);
                if (!rs.next()) {
                    out.println("<div class='alert alert-danger mt-3'>未找到对应的包裹ID，请检查后重试。</div>");
                }
                if (rs.getString("status").equals("已取件")) {
                    out.println("<div class='alert alert-danger mt-3'>该包裹已被取件，请勿重复取件。</div>");
                    flag = false;
                }
            }
            userId = rs.getString("user_id");
            if (flag) {
                String pickupSql = "UPDATE package SET status='已取件' WHERE package_id=" + pickup;
                int result = st.executeUpdate(pickupSql);
                if (result > 0) {
                    out.println("<div class='alert alert-success mt-3'>包裹取件成功，影响行数：" + result + "</div>");
                    String insertSql = "INSERT INTO pickup_record (package_id,user_id, pickup_time) VALUES ('" + pickup + "', '" + userId + "', NOW())";
                    st.executeUpdate(insertSql);
                } else {
                    out.println("<div class='alert alert-danger mt-3'>包裹取件失败，请检查包裹ID是否正确。</div>");
                }
            }
        }

        String pickupRecord = request.getParameter("pickup_record");
        if (pickupRecord != null && !pickupRecord.equals("")) {
            String pickupRecordSql = "SELECT * FROM pickup_record WHERE user_id IN (SELECT user_id FROM user WHERE username='" + pickupRecord + "')";
            ResultSet rs2 = st.executeQuery(pickupRecordSql);
            boolean found = false;
            StringBuilder pickupTable = new StringBuilder();
            pickupTable.append("<div class='mt-4 bg-white rounded p-3'><h5>取件记录：</h5>");
            pickupTable.append("<table class='table table-bordered'><thead><tr><th>包裹ID</th><th>取件时间</th></tr></thead><tbody>");
            while (rs2.next()) {
                found = true;
                pickupTable.append("<tr><td>")
                        .append(rs2.getInt("package_id"))
                        .append("</td><td>")
                        .append(rs2.getTimestamp("pickup_time"))
                        .append("</td></tr>");
            }
            pickupTable.append("</tbody></table></div>");
            if (found) {
                out.println(pickupTable.toString());
            } else {
                out.println("<div class='alert alert-warning mt-3'>未找到对应的取件记录，请检查用户名称是否正确。</div>");
            }
        }

        String feedback = request.getParameter("feedback");
        String uid = request.getParameter("uid");
        if (feedback != null && !feedback.equals("")) {
            String feedbackSql = "INSERT INTO feedback (content, user_id, feedback_time) VALUES ('" + feedback + "', '" + uid + "', NOW())";
            int feedbackResult = st.executeUpdate(feedbackSql);
            if (feedbackResult > 0) {
                out.println("<div class='alert alert-success mt-3'>用户反馈提交成功，感谢您的宝贵意见！</div>");
            } else {
                out.println("<div class='alert alert-danger mt-3'>用户反馈提交失败，请稍后再试。</div>");
            }
        }
    %>
</div>

<!-- Bootstrap 脚本 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
