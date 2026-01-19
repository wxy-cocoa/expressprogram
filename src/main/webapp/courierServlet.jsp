<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登入成功界面</title>

    <!-- Bootstrap 5 -->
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

<div class="container">
    <p class="text-center title">登入成功界面</p>
    <p class="text-center text-white fs-5">恭喜您成功登入，欢迎使用</p>

    <div class="row justify-content-center">

        <!-- 查询包裹 -->
        <div class="col-md-6 form-box">
            <form method="post">
                <h5 class="mb-3">查询投递的包裹</h5>
                <div class="mb-3">
                    <input type="text" class="form-control" name="select" placeholder="关键词">
                </div>
                <div class="mb-3">
                    <select name="type" class="form-select">
                        <option value="no" selected>无</option>
                        <option value="name">物品名称</option>
                        <option value="courier_id">快递员ID</option>
                        <option value="user_id">用户ID</option>
                        <option value="locker_id">快递柜ID</option>
                        <option value="company">公司名称</option>
                        <option value="status">取件状态</option>
                        <option value="delivery_time">存入时间</option>
                    </select>
                </div>
                <button class="btn btn-primary w-100" type="submit" value="select">查询</button>
            </form>
        </div>

        <!-- 录入包裹 -->
        <div class="col-md-6 form-box">
            <form method="post">
                <h5 class="mb-3">录入包裹</h5>
                <div class="row g-2">
                    <div class="col-12 col-sm-6">
                        <label class="form-label">包裹名称</label>
                        <input type="text" class="form-control" name="name">
                    </div>
                    <div class="col-12 col-sm-6">
                        <label class="form-label">快递员ID</label>
                        <input type="text" class="form-control" name="courier_id">
                    </div>
                    <div class="col-12 col-sm-6">
                        <label class="form-label">用户ID</label>
                        <input type="text" class="form-control" name="user_id">
                    </div>
                    <div class="col-12 col-sm-6">
                        <label class="form-label">快递柜ID</label>
                        <input type="text" class="form-control" name="locker_id">
                    </div>
                    <div class="col-12 col-sm-6">
                        <label class="form-label">公司名称</label>
                        <input type="text" class="form-control" name="company">
                    </div>
                    <div class="col-12 col-sm-6">
                        <label class="form-label">取件码</label>
                        <input type="text" class="form-control" name="pickup_code">
                    </div>
                </div>
                <button class="btn btn-success w-100 mt-3" type="submit" value="pickup">录入</button>
            </form>
        </div>

        <!-- 查询存件记录 -->
        <div class="col-md-6 form-box">
            <form method="post">
                <h5 class="mb-3">查询存件记录</h5>
                <input type="text" class="form-control mb-3" name="delivery_record" placeholder="快递员ID">
                <button type="submit" class="btn btn-info text-white w-100" value="delivery_record">查询存件记录</button>
            </form>
        </div>

        <!-- 统计信息 -->
        <div class="col-md-6 form-box">
            <h5 class="mb-3">快递统计量</h5>
            <%
                // ===== Java 开始（保持原逻辑） =====
                request.setCharacterEncoding("UTF-8");
                String sDBDriver   = "com.mysql.cj.jdbc.Driver";
                String sConnStr    = "jdbc:mysql://localhost:3306/expressprogram?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
                String username    = "root";
                String password    = "123456";

                try { Class.forName(sDBDriver); } catch (ClassNotFoundException ex) {}

                Connection conn = DriverManager.getConnection(sConnStr, username, password);
                Statement  stmt = conn.createStatement();

                // 统计：包裹总数
                String sql = "SELECT COUNT(*) AS total_packages FROM package";
                ResultSet rs = stmt.executeQuery(sql);
                if (rs.next()) {
                    int totalPackages = rs.getInt("total_packages");
                    out.println("<div class='alert alert-secondary py-2'>总包裹数量：<strong>"+ totalPackages +"</strong></div>");
                }
                // 统计：投递记录总数
                sql = "SELECT COUNT(*) AS total_deliveries FROM delivery_record";
                rs = stmt.executeQuery(sql);
                if (rs.next()) {
                    int totalDeliveries = rs.getInt("total_deliveries");
                    out.println("<div class='alert alert-secondary py-2 mb-0'>总投递记录数量：<strong>"+ totalDeliveries +"</strong></div>");
                }
            %>
        </div>
    </div>

    <%-- ============== 业务查询/插入/记录展示（保持原功能，改美化） ============== --%>
    <%
        /* ---------- 查询包裹 ---------- */
        String like = request.getParameter("select");
        String type = request.getParameter("type");
        if(type==null) type="no";

        if(like!=null && !like.trim().equals("")){
            if(!type.equals("no")){
                sql="SELECT * FROM package WHERE "+type+" LIKE '%"+like+"%'";
            } else {
                sql="SELECT * FROM package WHERE name LIKE '%"+like+"%' OR courier_id LIKE '%"+like+"%' OR user_id LIKE '%"+like+"%' OR locker_id LIKE '%"+like+"%' OR company LIKE '%"+like+"%' OR status LIKE '%"+like+"%' OR delivery_time LIKE '%"+like+"%'";
            }
            rs = stmt.executeQuery(sql);

            boolean has  = false;
            StringBuilder tb = new StringBuilder();
            tb.append("<div class='mt-4 table-responsive bg-white rounded p-3'>")
                    .append("<h5>查询结果</h5><table class='table table-bordered table-hover table-sm'>")
                    .append("<thead class='table-light'><tr>")
                    .append("<th>包裹ID</th><th>物品名称</th><th>用户ID</th><th>快递员ID</th><th>快递柜ID</th>")
                    .append("<th>公司</th><th>状态</th><th>存入时间</th></tr></thead><tbody>");

            while(rs.next()){
                has = true;
                tb.append("<tr>")
                        .append("<td>").append(rs.getInt("package_id")).append("</td>")
                        .append("<td>").append(rs.getString("name")).append("</td>")
                        .append("<td>").append(rs.getString("user_id")).append("</td>")
                        .append("<td>").append(rs.getString("courier_id")).append("</td>")
                        .append("<td>").append(rs.getString("locker_id")).append("</td>")
                        .append("<td>").append(rs.getString("company")).append("</td>")
                        .append("<td>").append(rs.getString("status")).append("</td>")
                        .append("<td>").append(rs.getString("delivery_time")).append("</td>")
                        .append("</tr>");
            }
            tb.append("</tbody></table></div>");

            if(has){
                out.println(tb.toString());
            } else {
                out.println("<div class='alert alert-warning mt-3'>未查询到相关记录。</div>");
            }
        }

        /* ---------- 录入包裹 ---------- */
        Statement st = conn.createStatement();
        String  name       = request.getParameter("name");
        String  courier_id = request.getParameter("courier_id");
        String  user_id    = request.getParameter("user_id");
        String  locker_id  = request.getParameter("locker_id");
        String  company    = request.getParameter("company");
        String  pickup_code= request.getParameter("pickup_code");

        if(courier_id!=null && !courier_id.isEmpty()
                && user_id!=null && !user_id.isEmpty()
                && locker_id!=null && !locker_id.isEmpty()){

            String insertPkg = "INSERT INTO package (name, courier_id, user_id, locker_id, company, status, delivery_time) "
                    + "VALUES ('"+name+"','"+courier_id+"','"+user_id+"','"+locker_id+"','"+company+"','待取件',NOW())";

            int res = st.executeUpdate(insertPkg);
            if(res>0){
                out.println("<div class='alert alert-success mt-3'>包裹存入成功，影响行数："+ res +"</div>");
                // 取出自增 package_id
                ResultSet rs2 = st.executeQuery("SELECT LAST_INSERT_ID() AS package_id");
                int package_id=0;
                if(rs2.next()) package_id = rs2.getInt("package_id");

                String insertRec = "INSERT INTO delivery_record (package_id,courier_id,locker_id,delivery_time,pickup_code) "
                        + "VALUES ('"+package_id+"','"+courier_id+"','"+locker_id+"',NOW(),'"+pickup_code+"')";
                st.executeUpdate(insertRec);
            } else {
                out.println("<div class='alert alert-danger mt-3'>包裹存入失败，请检查必填项。</div>");
            }
        }

        /* ---------- 查询存件记录 ---------- */
        String delivery_record = request.getParameter("delivery_record");
        if(delivery_record!=null && !delivery_record.isEmpty()){
            String deliverySql = "SELECT * FROM delivery_record WHERE courier_id='"+ delivery_record +"'";
            ResultSet rs3 = st.executeQuery(deliverySql);

            boolean hasRec=false;
            StringBuilder tb2 = new StringBuilder();
            tb2.append("<div class='mt-4 table-responsive bg-white rounded p-3'>")
                    .append("<h5>存件记录</h5><table class='table table-bordered table-hover table-sm'>")
                    .append("<thead class='table-light'><tr><th>包裹ID</th><th>快递柜ID</th><th>存入时间</th><th>取件码</th></tr></thead><tbody>");

            while(rs3.next()){
                hasRec=true;
                tb2.append("<tr>")
                        .append("<td>").append(rs3.getInt("package_id")).append("</td>")
                        .append("<td>").append(rs3.getString("locker_id")).append("</td>")
                        .append("<td>").append(rs3.getString("delivery_time")).append("</td>")
                        .append("<td>").append(rs3.getString("pickup_code")).append("</td>")
                        .append("</tr>");
            }
            tb2.append("</tbody></table></div>");

            if(hasRec){
                out.println(tb2.toString());
            }else{
                out.println("<div class='alert alert-warning mt-3'>未查询到对应存件记录。</div>");
            }
        }
    %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

