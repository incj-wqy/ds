<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="用户登录" />
</jsp:include>

<div class="container">
    <div class="auth-container">
        <div class="auth-header">
            <h2>欢迎回来</h2>
            <p style="color:#7f8c8d; margin-top:5px;">登录您的 SimpleMall 账号</p>
        </div>

        <%
            Cookie[] cs = request.getCookies();
            String un = "", pw = "";
            if (cs != null) {
                for (Cookie c : cs) {
                    if ("username".equals(c.getName())) un = c.getValue();
                    if ("password".equals(c.getName())) pw = c.getValue();
                }
            }
        %>

        <form action="${pageContext.request.contextPath}/UserServlet?action=login" method="post">
            <label>用户名</label>
            <input type="text" name="username" value="<%=un%>" placeholder="输入用户名" required>

            <label>密码</label>
            <input type="password" name="password" value="<%=pw%>" placeholder="输入密码" required>

            <div style="margin-bottom: 20px;">
                <label style="display:inline-flex; align-items:center; gap:5px; cursor:pointer;">
                    <input type="checkbox" name="remember" <%= (pw!=null && !pw.isEmpty())?"checked":"" %> style="width:auto;margin:0;">
                    记住密码
                </label>
            </div>

            <input type="submit" value="立即登录" style="width:100%;">
        </form>

        <div style="margin-top: 20px; text-align: center; font-size: 14px;">
            <span style="color:red;">${msg}</span>
            <br>
            没有账号？ <a href="${pageContext.request.contextPath}/UserServlet?action=toRegister" style="color:var(--primary-color);">去注册</a>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
