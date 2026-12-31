<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    private String esc(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    if (session.getAttribute("loginUser") != null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    String msg = (String) request.getAttribute("msg");
    String paramMsg = request.getParameter("msg");
    if (msg == null) {
        if ("timeout".equals(paramMsg)) {
            msg = "登录已过期，请重新登录";
        } else if ("logout".equals(paramMsg)) {
            msg = "已退出登录";
        }
    }
    String username = (String) request.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登录 - 店铺记账与库存管理系统</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="login-body">
    <div class="auth-card">

        <div class="auth-left">
            <span class="auth-badge">SHOP MANAGER</span>
            <h1>店铺记账与<br>库存管理系统</h1>
        </div>

        <div class="auth-right">
            <h2>登录系统</h2>
            <% if (msg != null) { %>
                <div class="alert <%= ("已退出登录".equals(msg)) ? "alert-success" : "alert-error" %>"><%= esc(msg) %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label>登录账号</label>
                    <input type="text" name="username" value="<%= username == null ? "" : esc(username) %>"
                           required autofocus>
                </div>
                <div class="form-group">
                    <label>登录密码</label>
                    <input type="password" name="password" required>
                </div>
                <button type="submit" class="btn btn-primary">登 录</button>
            </form>

            <div class="auth-tip">admin / 123456</div>
        </div>
    </div>
</body>
</html>
